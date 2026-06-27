import '../../data/models/user_model.dart';
import '../repository/home_repository.dart';

class GetUsers {

  final HomeRepository repository;

  GetUsers(this.repository);

  Future<List<UserModel>> call() {
    return repository.getUsers();
  }
}