import 'package:first_flutter_project/privew.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: WorkoutHomePage(),
    debugShowCheckedModeBanner: false,
  ));
}

class WorkoutHomePage extends StatelessWidget {
  const WorkoutHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "FitBuddy",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Hello, User 👋",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Ready for today's workout?",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "Categories",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryCard(label: "Cardio", imageUrl: 'https://i.pinimg.com/1200x/51/e0/58/51e05853212d06bf38ff49ea2d75639e.jpg',),
                    CategoryCard(label: "Strength", imageUrl: 'https://i.pinimg.com/1200x/ab/9b/4c/ab9b4ca61f300792a8e87301e2b124d9.jpg',),
                    CategoryCard(label: "Yoga", imageUrl: 'https://i.pinimg.com/1200x/0b/79/23/0b79231371a9486aef0829fd555e17c1.jpg',),
                    CategoryCard(label: "HIIT", imageUrl: 'https://i.pinimg.com/1200x/ca/4d/1c/ca4d1ca44a867adb45e8b220e3ebb5e9.jpg',),
                    CategoryCard(label: "Stretching", imageUrl: 'https://i.pinimg.com/736x/92/23/91/922391d1356f680310b9a620438455c4.jpg',),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "Workouts",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              WorkoutCard(
                title: "Full Body Burn",
                imageUrl: "https://i.pinimg.com/736x/3f/d6/1e/3fd61e2aa2b8e51abee8aea3a17c7a97.jpg",
              ),
              const SizedBox(height: 16),
              WorkoutCard(
                title: "Morning Yoga",
                imageUrl: "https://i.pinimg.com/1200x/06/86/a3/0686a396c70eb9be31e7e18bc10181b0.jpg",
              ),
              const SizedBox(height: 16),
              WorkoutCard(
                title: "Strength Builder",
                imageUrl: "https://i.pinimg.com/736x/8a/20/48/8a20480ea00ba122557c987e19957bde.jpg",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class CategoryCard extends StatelessWidget {
  final String label;
  final String imageUrl;

  const CategoryCard({
    super.key,
    required this.label,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Add navigation logic here if needed
      },
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.grey[850],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 50,
                width: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 50,
                    width: 50,
                    color: Colors.grey[700],
                    child: const Icon(Icons.broken_image, color: Colors.white54),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class WorkoutCard extends StatelessWidget {
  final String title;
  final String imageUrl;

  const WorkoutCard({super.key, required this.title, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey[800],
                  child: const Icon(Icons.image, color: Colors.white30),
                );
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PreviewPage(title: title),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[800],
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "PREVIEW",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => StartWorkoutPage(title: title),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[700],
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "START",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
