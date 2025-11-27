import 'package:flutter/material.dart';
import 'dart:async';

class StartWorkoutPage extends StatefulWidget {
  final String title;
  const StartWorkoutPage({super.key, required this.title});

  @override
  State<StartWorkoutPage> createState() => _StartWorkoutPageState();
}

class _StartWorkoutPageState extends State<StartWorkoutPage> {
  int countdown = 3;
  bool showTimer = false;
  Duration workoutDuration = const Duration(minutes: 30);
  Timer? _timer;
  bool isRunning = true;

  @override
  void initState() {
    super.initState();
    startCountdown();
  }

  void startCountdown() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown > 1) {
        setState(() => countdown--);
      } else {
        timer.cancel();
        setState(() {
          countdown = 0;
          showTimer = true;
        });
        startWorkoutTimer();
      }
    });
  }

  void startWorkoutTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (workoutDuration.inSeconds > 0 && isRunning) {
        setState(() {
          workoutDuration -= const Duration(seconds: 1);
        });
      } else if (workoutDuration.inSeconds == 0) {
        timer.cancel();
      }
    });
  }

  void toggleTimer() {
    setState(() => isRunning = !isRunning);
    if (isRunning) {
      startWorkoutTimer();
    } else {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(d.inMinutes)}:${twoDigits(d.inSeconds % 60)}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: showTimer
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Workout in Progress",
              style: TextStyle(color: Colors.white54, fontSize: 20),
            ),
            const SizedBox(height: 20),
            Text(
              formatDuration(workoutDuration),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 64,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: toggleTimer,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[800],
                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                isRunning ? "PAUSE" : "RESUME",
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        )
            : Text(
          countdown == 0 ? "GO!" : "$countdown",
          style: TextStyle(
            fontSize: countdown == 0 ? 60 : 100,
            color: countdown == 0 ? Colors.greenAccent : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
