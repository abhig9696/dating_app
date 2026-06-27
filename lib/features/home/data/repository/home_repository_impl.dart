import '../../domain/repository/home_repository.dart';
import '../datasource/home_remote_datasource.dart';
import '../models/user_model.dart';

class HomeRepositoryImpl implements HomeRepository {

  final HomeRemoteDatasource remote;

  HomeRepositoryImpl(this.remote);

  @override
  Future<List<UserModel>> getUsers() {

    return remote.getUsers();
  }
}