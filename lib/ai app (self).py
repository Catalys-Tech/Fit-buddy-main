# main.py
# FastAPI starter for a Jarvis-style voice fitness coach
# Run (dev): uvicorn main:app --reload
# NOTE: This is a demo. Replace in-memory stores and open endpoints with auth & persistence for prod.

from fastapi import FastAPI, WebSocket, WebSocketDisconnect, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field
from typing import List, Literal, Optional, Dict, Any
import asyncio, time, uuid, os, logging
from datetime import datetime, timezone

logging.basicConfig(level=logging.INFO)

# --- App & CORS ---
app = FastAPI(title="Catalys Coach API", version="0.1.0")
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # tighten in prod (e.g. ["https://app.catalys.example"])
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# --- In-memory demo stores (replace with Postgres / Redis) ---
USERS: Dict[str, Dict[str, Any]] = {
    "demo": {
        "id": "demo",
        "age": 24,
        "height_cm": 172,
        "weight_kg": 74,
        "goal": "weight_loss",
        "equipment": ["mat", "bands"],
        "injuries": ["right_knee"],
        "diet": "veg",
        "adherence": 0.68,
        "sleep_h": 6.2,
        "meds": [],
    }
}

PRODUCTS: Dict[str, Dict[str, Any]] = {
    "CAT-CREATINE-300g": {
        "sku": "CAT-CREATINE-300g",
        "name": "Catalys Creatine Monohydrate 300g",
        "dosage": "3–5 g/day",
        "contra": ["kidney_disease"],
    },
    "CAT-ELECTROLYTE": {
        "sku": "CAT-ELECTROLYTE",
        "name": "Catalys Electrolyte Mix",
        "dosage": "1 scoop pre/wo",
        "contra": [],
    },
}

# --- Schemas ---
class Readiness(BaseModel):
    sleep_h: float = 7.0
    soreness: int = 0
    rpe_last: int = 6

class BuildPlanIn(BaseModel):
    user_id: str = "demo"
    goal: Literal["weight_loss", "strength", "mobility", "yoga_reset"]
    time_available_min: int = Field(ge=5, le=120)
    equipment: List[str] = Field(default_factory=list)
    readiness: Readiness = Readiness()

class PlanBlock(BaseModel):
    type: str
    duration: Optional[int] = None
    rounds: Optional[int] = None
    work: Optional[int] = None
    rest: Optional[int] = None
    moves: Optional[List[str]] = None
    items: Optional[List[str]] = None

class BuildPlanOut(BaseModel):
    blocks: List[PlanBlock]
    est_kcal: int

class RecommendSuppIn(BaseModel):
    user_id: str = "demo"
    goal: Literal["weight_loss", "strength", "mobility", "general"] = "general"

class StackItem(BaseModel):
    sku: str
    dosage: str
    reason: str
    contra: List[str] = Field(default_factory=list)

class RecommendSuppOut(BaseModel):
    stack: List[StackItem]
    disclaimer: str

class OrchestrateIn(BaseModel):
    user_id: str = "demo"
    text: str

class OrchestrateOut(BaseModel):
    text: str
    actions: List[Dict[str, Any]] = []
    tts_url: Optional[str] = None

# --- Utilities ---
def get_user(uid: str) -> Dict[str, Any]:
    if uid not in USERS:
        raise HTTPException(404, detail="user not found")
    return USERS[uid]

def now() -> datetime:
    return datetime.now(timezone.utc)

# Very tiny rules engine for demo
MOVES_DEFAULT = ["Bodyweight Squat", "Push-up", "Mountain Climber", "Burpee"]

# --- Timer helpers ---
TIMERS: Dict[str, float] = {}  # timer_id -> epoch_seconds_ends_at

def create_timer(seconds: int) -> Dict[str, Any]:
    """Create a timer and return metadata. Use this for both internal calls and the HTTP route."""
    tid = str(uuid.uuid4())
    ends_at_ts = time.time() + int(seconds)
    TIMERS[tid] = ends_at_ts
    # return ISO strings for clients
    ends_at_iso = datetime.fromtimestamp(ends_at_ts, tz=timezone.utc).isoformat()
    logging.info("Created timer %s ends_at %s", tid, ends_at_iso)
    return {"timer_id": tid, "ends_at": ends_at_iso, "ends_at_ts": ends_at_ts}

# --- Tool: build_today_plan ---
@app.post("/tools/build_today_plan", response_model=BuildPlanOut)
async def build_today_plan(inp: BuildPlanIn):
    blocks: List[PlanBlock] = [
        PlanBlock(type="warmup", duration=5, items=["Cat-Cow x8", "Inchworm x6"])
    ]
    if inp.readiness.soreness >= 7 or inp.readiness.sleep_h < 5.5:
        blocks.append(PlanBlock(type="mobility", duration=20, items=["90/90", "Thread the Needle", "Hamstring stretch"]))
    else:
        blocks.append(PlanBlock(type="hiit", rounds=4, work=40, rest=20, moves=MOVES_DEFAULT))
        if inp.time_available_min >= 25:
            blocks.append(PlanBlock(type="core", duration=6, items=["Dead Bug 3x8", "Side Plank 2x30s/side"]))
    blocks.append(PlanBlock(type="cooldown", duration=6, items=["Child’s Pose", "Seated Fold"]))
    return BuildPlanOut(blocks=blocks, est_kcal=220)

# --- Tool: recommend_supplements ---
@app.post("/tools/recommend_supplements", response_model=RecommendSuppOut)
async def recommend_supplements(inp: RecommendSuppIn):
    u = get_user(inp.user_id)
    stack: List[StackItem] = []
    # basic adherence & sleep gate
    if u.get("adherence", 0) >= 0.7 and u.get("sleep_h", 0) >= 6.5:
        stack.append(StackItem(
            sku="CAT-CREATINE-300g",
            dosage=PRODUCTS["CAT-CREATINE-300g"]["dosage"],
            reason="strength & performance support",
            contra=PRODUCTS["CAT-CREATINE-300g"]["contra"],
        ))
    stack.append(StackItem(
        sku="CAT-ELECTROLYTE",
        dosage=PRODUCTS["CAT-ELECTROLYTE"]["dosage"],
        reason="hydration during HIIT",
        contra=PRODUCTS["CAT-ELECTROLYTE"]["contra"],
    ))
    disclaimer = "Wellness advice only, not medical. Avoid if contraindicated; stop if adverse effects."
    return RecommendSuppOut(stack=stack, disclaimer=disclaimer)

# --- Tool: start_rest_timer (server push via WS) ---
@app.post("/tools/start_rest_timer")
async def start_rest_timer(seconds: int = 60):
    return create_timer(seconds)

# --- WS: timer ticks ---
@app.websocket("/ws/timer/{timer_id}")
async def timer_socket(ws: WebSocket, timer_id: str):
    await ws.accept()
    try:
        while True:
            ends = TIMERS.get(timer_id)
            if not ends:
                # if not found, explicit done status so client can act
                await ws.send_json({"event": "done", "status": "not_found"})
                break
            remaining = int(max(0, ends - time.time()))
            await ws.send_json({"event": "tick", "remaining": remaining})
            if remaining <= 0:
                await ws.send_json({"event": "done", "status": "completed"})
                TIMERS.pop(timer_id, None)
                break
            # yield to event loop and wait ~1s
            await asyncio.sleep(1)
    except WebSocketDisconnect:
        logging.info("WebSocket disconnected for timer %s", timer_id)
    except Exception as e:
        logging.exception("WS error for timer %s: %s", timer_id, e)
        try:
            await ws.send_json({"event": "error", "detail": str(e)})
        except Exception:
            pass
    finally:
        try:
            await ws.close()
        except Exception:
            pass

# --- Tiny intent classifier (stub) ---
def classify(text: str) -> str:
    t = text.lower()
    # simple keyword mapping — replace with LLM or trained classifier as needed
    timer_k = ["timer", "rest", "countdown"]
    plan_k = ["easy", "modify", "change plan", "adjust", "modify plan"]
    supp_k = ["supplement", "stack", "creatine", "electrolyte"]
    commerce_k = ["buy", "add to cart", "order"]

    if any(k in t for k in timer_k):
        return "start_timer"
    if any(k in t for k in plan_k):
        return "plan_update"
    if any(k in t for k in supp_k):
        return "supplement_advice"
    if any(k in t for k in commerce_k):
        return "commerce"
    return "question"

# --- Fake TTS (stub that returns a pretend URL) ---
def synthesize(text: str, voice: str = "default") -> str:
    # Replace with real TTS; here we just pretend a URL. Accept voice param later.
    return f"https://example.com/tts/{uuid.uuid4()}.mp3"

# --- Orchestrator ---
@app.post("/orchestrate", response_model=OrchestrateOut)
async def orchestrate(inp: OrchestrateIn):
    u = get_user(inp.user_id)
    intent = classify(inp.text)
    actions: List[Dict[str, Any]] = []

    if intent == "start_timer":
        seconds = 60
        timer = create_timer(seconds)
        actions.append({"type": "start_timer", "seconds": seconds, "timer_id": timer["timer_id"], "ends_at": timer["ends_at"]})
        reply = "Starting a 60-second rest. Breathe slow through the nose."

    elif intent == "plan_update":
        plan = await build_today_plan(BuildPlanIn(
            user_id=inp.user_id,
            goal=u.get("goal", "weight_loss"),
            time_available_min=25,
            equipment=u.get("equipment", []),
            readiness=Readiness(sleep_h=u.get("sleep_h", 7), soreness=2, rpe_last=6)
        ))
        actions.append({"type": "show_plan", "plan": plan.dict()})
        reply = "Adjusted today to a lighter circuit with mobility and core. Ready to start?"

    elif intent == "supplement_advice":
        rec = await recommend_supplements(RecommendSuppIn(user_id=inp.user_id, goal=u.get("goal", "general")))
        actions.append({"type": "show_stack", "stack": [s.dict() for s in rec.stack]})
        reply = f"Based on your consistency, I suggest {', '.join([PRODUCTS[s.sku]['name'] for s in rec.stack])}. I’ll display details and safety notes."

    elif intent == "commerce":
        reply = "I can add items to your cart after you confirm the exact product and quantity. Which one?"

    else:  # generic Q&A placeholder
        reply = "Today’s plan is 4 rounds, 40 on 20 off. Keep chest proud on squats and drive through heels. Want me to count you in?"

    tts_url = synthesize(reply)
    return OrchestrateOut(text=reply, actions=actions, tts_url=tts_url)

# --- Health check ---
@app.get("/health")
def health():
    return {"ok": True, "service": "Catalys Coach", "version": "0.1.0"}

"""
Notes / Next steps
- Persistence: move TIMERS to Redis (for multi-process) and users/products to Postgres.
- Auth: add JWT/session auth for all non-demo endpoints.
- TTS & ASR: plug a cloud provider or local model; cache common prompts.
- LLM: replace classify() with a small intent model or call an LLM; return structured actions via function-calling JSON.
- Rate limits & quotas: add request limiting for public endpoints.
- WebSocket: consider heartbeat/ping handling; consider channel permissions so users can only subscribe to their timers.
"""
