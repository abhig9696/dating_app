import 'package:flutter/material.dart';

class PromptSection extends StatelessWidget {
  const PromptSection({super.key});

  Widget card(String q, String a) {

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            q,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            a,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [

          card(
            "My perfect weekend",
            "Coffee, mountains and a sunset drive.",
          ),

          card(
            "Green Flag",
            "Kindness & good communication.",
          ),

          card(
            "Fun Fact",
            "I never skip dessert 🍰",
          ),
        ],
      ),
    );
  }
}