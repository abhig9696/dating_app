import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_bottom_navigation.dart';
import '../widgets/swipe_card_stack.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(FetchUsers());
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<HomeBloc>();

    bloc.add(RefreshUsers());

    await bloc.stream.firstWhere(
          (state) => state is HomeLoaded || state is HomeError,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F4F2),

      bottomNavigationBar: const HomeBottomNavigation(),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            const HomeAppBar(),

            const SizedBox(height: 15),

            Expanded(
              child: RefreshIndicator(
                onRefresh: _onRefresh,

                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return ListView(
                      physics:
                      const AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      children: [
                        SizedBox(
                          height: constraints.maxHeight,
                          child: const SwipeStack(),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}