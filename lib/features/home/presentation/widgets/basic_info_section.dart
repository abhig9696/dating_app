import 'package:flutter/material.dart';

class BasicInfoSection extends StatelessWidget {
  const BasicInfoSection({super.key});

  Widget tile(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [

          Icon(icon, color: Colors.pink),

          const SizedBox(width: 12),

          Text(text),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [

          tile(Icons.work, "Software Engineer"),

          tile(Icons.height, "5'6\""),

          tile(Icons.favorite, "Serious Relationship"),

          tile(Icons.school, "Graduate"),
        ],
      ),
    );
  }
}