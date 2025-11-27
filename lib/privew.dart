import 'package:flutter/material.dart';

class PreviewPage extends StatelessWidget {
  final String title;
  const PreviewPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Workout description
            Text(
              "Full Body Burn",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "A high-intensity workout targeting every major muscle group. Improve your strength, burn fat, and build endurance.",
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 20),

            // Workout info
            Row(
              children: [
                Icon(Icons.timer, color: Colors.white54),
                const SizedBox(width: 8),
                Text("30 minutes", style: TextStyle(color: Colors.white70)),
                const SizedBox(width: 24),
                Icon(Icons.fitness_center, color: Colors.white54),
                const SizedBox(width: 8),
                Text("Intermediate", style: TextStyle(color: Colors.white70)),
              ],
            ),
            const SizedBox(height: 20),

            // Exercise List
            Text(
              "Exercises",
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...[
              "Jumping Jacks – 1 min",
              "Push-Ups – 3 sets",
              "Bodyweight Squats – 3 sets",
              "Mountain Climbers – 1 min",
              "Lunges – 3 sets",
              "Plank – 60 sec"
            ].map(
                  (exercise) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: Row(
                  children: [
                    Icon(Icons.fiber_manual_record, size: 10, color: Colors.white38),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        exercise,
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // Start Workout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => StartWorkoutPage(title: title)),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "START WORKOUT",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Dummy Start Page
class StartWorkoutPage extends StatelessWidget {
  final String title;
  const StartWorkoutPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Starting: $title"),
        backgroundColor: Colors.black,
      ),
      body: const Center(
        child: Text(
          "Workout in progress...",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
