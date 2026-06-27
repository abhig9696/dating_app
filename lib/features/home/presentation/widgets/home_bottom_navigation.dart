import 'package:flutter/material.dart';

class HomeBottomNavigation extends StatefulWidget {
  const HomeBottomNavigation({super.key});

  @override
  State<HomeBottomNavigation> createState() =>
      _HomeBottomNavigationState();
}

class _HomeBottomNavigationState
    extends State<HomeBottomNavigation> {

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 8,
        ),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.08),
              blurRadius: 20,
              offset: const Offset(0, 10),
            )
          ],
        ),

        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.spaceAround,

          children: [

            _item(
              icon: Icons.home_filled,
              index: 0,
              label: "Home",
            ),

            _item(
              icon: Icons.favorite_outline,
              index: 1,
              label: "Likes",
            ),

            _item(
              icon: Icons.chat_bubble_outline,
              index: 2,
              label: "Chats",
            ),

            _item(
              icon: Icons.calendar_month_outlined,
              index: 3,
              label: "Events",
            ),

            _item(
              icon: Icons.person_outline,
              index: 4,
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  Widget _item({
    required IconData icon,
    required int index,
    required String label,
  }) {

    final selected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(30),

        onTap: () {

          setState(() {
            selectedIndex = index;
          });

        },

        child: AnimatedContainer(
          duration:
          const Duration(milliseconds: 250),

          padding: const EdgeInsets.symmetric(
            vertical: 10,
          ),

          decoration: BoxDecoration(
            color: selected
                ? const Color(0xffFFE8ED)
                : Colors.transparent,

            borderRadius:
            BorderRadius.circular(30),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Icon(
                icon,
                color: selected
                    ? const Color(0xffE94057)
                    : Colors.grey,
              ),

              const SizedBox(height: 4),

              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: selected
                      ? const Color(0xffE94057)
                      : Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}