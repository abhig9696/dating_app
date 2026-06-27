import 'package:dating_app/features/home/presentation/widgets/user_profile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/home_bloc.dart';
import '../bloc/home_state.dart';
import 'profile_card.dart';

class SwipeStack extends StatefulWidget {
  const SwipeStack({super.key});

  @override
  State<SwipeStack> createState() => _SwipeStackState();
}

class _SwipeStackState extends State<SwipeStack> {

  late final PageController _pageController;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(
      viewportFraction: 0.93,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {

        if (state is HomeLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is HomeError) {
          return Center(
            child: Text(state.message),
          );
        }

        if (state is HomeLoaded) {

          return PageView.builder(
            controller: _pageController,

            physics: const BouncingScrollPhysics(),

            itemCount: state.users.length,

            itemBuilder: (context, index) {

              return AnimatedBuilder(

                animation: _pageController,

                builder: (context, child) {

                  double scale = 1.0;

                  if (_pageController.position.hasContentDimensions) {

                    double page =
                        _pageController.page ?? 0;

                    double difference =
                    (page - index).abs();

                    scale = 1 - (difference * .05);

                    if (scale < .93) {
                      scale = .93;
                    }
                  }

                  return Transform.scale(
                    scale: scale,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      child: UserProfileCard(
                        user: state.users[index],
                      ),
                    ),
                  );
                },
              );
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}