import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [

          _circleButton(Icons.menu),

          const Spacer(),

          Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.05),
                  blurRadius: 10,
                ),
              ],
            ),
            child: const Row(
              children: [

                CircleAvatar(
                  radius: 4,
                  backgroundColor: Colors.pink,
                ),

                SizedBox(width: 8),

                Text(
                  "Daily 25",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          _circleButton(Icons.flash_on_outlined),

          const SizedBox(width: 10),

          _circleButton(Icons.tune),

          const SizedBox(width: 10),

          Stack(
            children: [

              _circleButton(Icons.notifications_none),

              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  height: 8,
                  width: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon) {
    return Container(
      height: 46,
      width: 46,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withOpacity(.05),
          ),
        ],
      ),
      child: Icon(icon),
    );
  }
}