import 'package:flutter/material.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [

          _circle(Icons.menu),

          const Spacer(),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 11,
            ),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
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
                  ),
                )
              ],
            ),
          ),

          const Spacer(),

          _circle(Icons.flash_on_outlined),

          const SizedBox(width: 12),

          _circle(Icons.tune),

          const SizedBox(width: 12),

          Stack(
            children: [

              _circle(Icons.notifications_none),

              Positioned(
                right: 3,
                top: 3,
                child: Container(
                  height: 9,
                  width: 9,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  static Widget _circle(IconData icon) {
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
          )
        ],
      ),
      child: Icon(icon),
    );
  }
}