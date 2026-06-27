import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_users.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetUsers getUsers;

  HomeBloc(this.getUsers) : super(HomeInitial()) {
    on<FetchUsers>(_fetchUsers);
    on<RefreshUsers>(_fetchUsers);
  }

  Future<void> _fetchUsers(
      HomeEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(HomeLoading());

    try {
      final users = await getUsers();

      emit(HomeLoaded(users));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}