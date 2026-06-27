import 'package:get_it/get_it.dart';

import '../features/home/data/datasource/home_remote_datasource.dart';
import '../features/home/data/repository/home_repository_impl.dart';
import '../features/home/domain/repository/home_repository.dart';
import '../features/home/domain/usecases/get_users.dart';
import '../features/home/presentation/bloc/home_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // DataSource
  sl.registerLazySingleton<HomeRemoteDatasource>(
        () => HomeRemoteDatasource(),
  );

  // Repository
  sl.registerLazySingleton<HomeRepository>(
        () => HomeRepositoryImpl(sl()),
  );

  // UseCase
  sl.registerLazySingleton(
        () => GetUsers(sl()),
  );

  // Bloc
  sl.registerFactory(
        () => HomeBloc(sl()),
  );
}