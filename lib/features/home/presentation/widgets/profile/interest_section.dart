import 'package:flutter/material.dart';

class InterestSection extends StatelessWidget {
  const InterestSection({super.key});

  final List<String> interests = const [
    "Travel",
    "Coffee",
    "Music",
    "Photography",
    "Gym",
    "Movies",
    "Dogs",
    "Cooking",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Interests",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: interests.map((e) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xffF5F5F5),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(e),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}