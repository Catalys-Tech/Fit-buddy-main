import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String imagePath;
  final String caption;

  const PostCard({
    super.key,
    required this.imagePath,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0), // light grey background
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            child: Image.asset(
              imagePath,
              width: double.infinity,
              height: 280,
              fit: BoxFit.cover,
            ),
          ),

          // Caption
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              caption,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
