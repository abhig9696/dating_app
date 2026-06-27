import 'package:dio/dio.dart';

import '../../../../core/network/dio_client.dart';
import '../models/user_model.dart';

class HomeRemoteDatasource {

  Future<List<UserModel>> getUsers() async {

    Response response =
    await DioClient.dio.get("?results=20");

    final List users = response.data["results"];

    return users
        .map((e) => UserModel.fromJson(e))
        .toList();
  }
}