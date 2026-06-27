// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
//
// import '../../data/models/user_model.dart';
// import '../widgets/about_section.dart';
// import '../widgets/basic_info_section.dart';
// import '../widgets/profile/interest_section.dart';
// import '../widgets/profile/prompt_section.dart';
// import '../widgets/profile/video_section.dart';
// import '../widgets/compliment_bottom_sheet.dart';
//
// class ProfileDetailPage extends StatelessWidget {
//   final UserModel user;
//
//   const ProfileDetailPage({
//     super.key,
//     required this.user,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF7F4F2),
//
//       body: Stack(
//         children: [
//
//           CustomScrollView(
//             slivers: [
//
//               SliverAppBar(
//                 expandedHeight: 560,
//                 pinned: true,
//                 backgroundColor: Colors.black,
//                 automaticallyImplyLeading: false,
//
//                 flexibleSpace: FlexibleSpaceBar(
//                   background: Stack(
//                     fit: StackFit.expand,
//                     children: [
//
//                       Hero(
//                         tag: user.image,
//                         child: CachedNetworkImage(
//                           imageUrl: user.image,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//
//                       Container(
//                         decoration: const BoxDecoration(
//                           gradient: LinearGradient(
//                             begin: Alignment.topCenter,
//                             end: Alignment.bottomCenter,
//                             colors: [
//                               Colors.transparent,
//                               Colors.transparent,
//                               Colors.black87,
//                             ],
//                           ),
//                         ),
//                       ),
//
//                       SafeArea(
//                         child: Padding(
//                           padding: const EdgeInsets.all(16),
//                           child: Align(
//                             alignment: Alignment.topLeft,
//                             child: CircleAvatar(
//                               backgroundColor: Colors.white,
//                               child: IconButton(
//                                 icon: const Icon(Icons.arrow_back),
//                                 onPressed: () => Navigator.pop(context),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//
//                       Positioned(
//                         left: 24,
//                         right: 24,
//                         bottom: 30,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//
//                             Text(
//                               "${user.name}, ${user.age}",
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 34,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//
//                             const SizedBox(height: 10),
//
//                             Row(
//                               children: [
//
//                                 const Icon(
//                                   Icons.location_on,
//                                   color: Colors.white70,
//                                   size: 18,
//                                 ),
//
//                                 const SizedBox(width: 5),
//
//                                 Text(
//                                   "${user.city}, ${user.country}",
//                                   style: const TextStyle(
//                                     color: Colors.white70,
//                                   ),
//                                 ),
//                               ],
//                             ),
//
//                             const SizedBox(height: 12),
//
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 14,
//                                 vertical: 8,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: Colors.white24,
//                                 borderRadius:
//                                 BorderRadius.circular(30),
//                               ),
//                               child: const Text(
//                                 "Looking for a serious relationship",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               const SliverToBoxAdapter(
//                 child: AboutSection(),
//               ),
//
//               const SliverToBoxAdapter(
//                 child: BasicInfoSection(),
//               ),
//
//               const SliverToBoxAdapter(
//                 child: InterestSection(),
//               ),
//
//               const SliverToBoxAdapter(
//                 child: PromptSection(),
//               ),
//
//               const SliverToBoxAdapter(
//                 child: VideoSection(),
//               ),
//
//               const SliverToBoxAdapter(
//                 child: SizedBox(height: 100),
//               ),
//             ],
//           ),
//
//           Positioned(
//             right: 20,
//             bottom: 30,
//             child: FloatingActionButton(
//               backgroundColor: Colors.white,
//               onPressed: () {
//                 showModalBottomSheet(
//                   context: context,
//                   isScrollControlled: true,
//                   backgroundColor: Colors.transparent,
//                   builder: (_) =>
//                   const ComplimentBottomSheet(),
//                 );
//               },
//               child: const Icon(
//                 Icons.local_florist,
//                 color: Colors.pink,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }