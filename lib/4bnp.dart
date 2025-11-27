import 'package:flutter/material.dart';
import 'log in or sign up.dart'; // This is your landing screen import

class ProfilerPage extends StatelessWidget {
  const ProfilerPage({super.key});

  @override
  Widget build(BuildContext context) {
    // User info (static for now)
    const String name = "Alex Johnson";
    const String email = "alex.johnson@example.com";
    const String imageUrl = ""; // You can add a profile picture URL here

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Profile", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Info
            Row(
              children: [
                // Avatar
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.grey[800],
                  backgroundImage: imageUrl.isNotEmpty ? NetworkImage(imageUrl) : null,
                  child: imageUrl.isEmpty
                      ? const Icon(Icons.person, size: 40, color: Colors.white54)
                      : null,
                ),
                const SizedBox(width: 16),
                // Name & Email
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                      const SizedBox(height: 4),
                      Text(email, style: const TextStyle(color: Colors.white54)),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.edit, color: Colors.white),
                )
              ],
            ),

            const SizedBox(height: 30),

            // Basic Stats (Weight, Height, Age)
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                StatBox(label: "Weight", value: "70 kg"),
                StatBox(label: "Height", value: "175 cm"),
                StatBox(label: "Age", value: "24"),
              ],
            ),

            const SizedBox(height: 30),

            // Workout Summary Title
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Workout Summary",
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 16),

            // Workout Stats
            const SummaryTile(icon: Icons.directions_walk, label: "Steps", value: "7,800"),
            SizedBox(height: 12),
            const SummaryTile(icon: Icons.local_fire_department, label: "Calories", value: "320 kcal"),
            SizedBox(height: 12),
            const SummaryTile(icon: Icons.fitness_center, label: "Workouts", value: "15"),

            const Spacer(),

            // Logout Button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => LandingScreen()));
              },
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text("Log Out", style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget for small user stats like Weight, Height, Age
class StatBox extends StatelessWidget {
  final String label;
  final String value;

  const StatBox({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }
}

// Widget for workout summary tiles
class SummaryTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const SummaryTile({super.key, required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 16),
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
          ),
          Text(value, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
