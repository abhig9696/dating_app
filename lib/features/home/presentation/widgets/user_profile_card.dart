import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dating_app/features/home/presentation/widgets/profile_card.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../data/models/user_model.dart';
import '../pages/profile_detail_page.dart';
import 'compliment_bottom_sheet.dart';

class UserProfileCard extends StatelessWidget {
  final UserModel user;

  const UserProfileCard({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    final random = Random(user.name.hashCode);

    final match = 75 + random.nextInt(24);
    final trust = 90 + random.nextInt(10);
    final reply = 1 + random.nextInt(8);

    return Padding(
      padding: const EdgeInsets.only(
        left: 10,
        right: 10,
        bottom: 18,
      ),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProfileDetailPage(user: user),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.12),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Stack(
              fit: StackFit.expand,
              children: [

                /// IMAGE
                Hero(
                  tag: user.image,
                  child: CachedNetworkImage(
                    imageUrl: user.image,
                    fit: BoxFit.cover,
                  ),
                ),

                /// DARK GRADIENT
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                        Color(0xDD000000),
                      ],
                    ),
                  ),
                ),

                /// MATCH CHIPS
                Positioned(
                  top: 22,
                  left: 18,
                  child: Row(
                    children: [

                      StatusChip(
                        color: AppColors.blue,
                        title: "$match% Match",
                      ),

                      const SizedBox(width: 8),

                      StatusChip(
                        color: AppColors.green,
                        title: "$trust% Trust",
                      ),

                      const SizedBox(width: 8),

                      StatusChip(
                        color: AppColors.orange,
                        title: "~${reply}m",
                      ),
                    ],
                  ),
                ),

                /// USER INFO
                Positioned(
                  left: 22,
                  right: 22,
                  bottom: 30,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "${user.name}, ${user.age}",
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [

                          const Icon(
                            Icons.location_on,
                            color: Colors.white70,
                            size: 18,
                          ),

                          const SizedBox(width: 4),

                          Expanded(
                            child: Text(
                              "${user.city}, ${user.country}",
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "Looking for a serious relationship",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                /// ROSE BUTTON
                Positioned(
                  right: 20,
                  bottom: 65,
                  child: Material(
                    color: Colors.white,
                    elevation: 10,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) =>
                          const ComplimentBottomSheet(),
                        );
                      },
                      child: const SizedBox(
                        width: 60,
                        height: 60,
                        child: Icon(
                          Icons.local_florist,
                          color: Colors.pink,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}