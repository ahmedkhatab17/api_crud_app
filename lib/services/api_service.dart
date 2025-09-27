import 'package:crud_task/models/user.dart';
import 'package:dio/dio.dart';

class ApiService {
  final String baseUrl =
      'https://68d8463c2144ea3f6da7bece.mockapi.io/users/users';
  final Dio _dio = Dio();

  Future<List<User>> getUsers() async {
    final response = await _dio.get(baseUrl);
    return (response.data as List).map((u) => User.fromJson(u)).toList();
  }

  Future<Response> createUser(User user) async {
    final response = await _dio.post(baseUrl, data: user.toJson());
    return response;
  }

  Future<Response> updateUser(User user) async {
    final response = await _dio.put('$baseUrl/${user.id}', data: user.toJson());
    return response;
  }

  Future<Response> deleteUser(String id) async {
    final response = await _dio.delete('$baseUrl/$id');
    return response;
  }
}
