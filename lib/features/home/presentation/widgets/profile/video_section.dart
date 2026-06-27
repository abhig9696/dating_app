import 'package:flutter/material.dart';

class VideoSection extends StatelessWidget {
  const VideoSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.all(16),
      height: 240,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        image: const DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=900",
          ),
          fit: BoxFit.cover,
        ),
      ),

      child: Stack(
        children: [

          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: Colors.black26,
            ),
          ),

          const Center(
            child: CircleAvatar(
              radius: 34,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.play_arrow,
                size: 42,
                color: Colors.pink,
              ),
            ),
          ),

          const Positioned(
            left: 20,
            bottom: 20,
            child: Text(
              "Video Introduction",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}