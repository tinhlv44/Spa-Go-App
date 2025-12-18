import 'package:dio/dio.dart';
import 'package:spa_time_app/src/core/model/base_response.dart';
import '../../domain/entities/user.dart';
import '../models/loginresponse_model.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponse> login(String email, String password);
  Future<LoginResponse> register(
    String email,
    String password,
    String name,
    String phone,
  );
  Future<List<UserModel>> getUsers();
  Future<User> getProfile(String token);
  Future<void> logout(String refreshToken);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl(this.dio);

  @override
  Future<LoginResponse> login(String email, String password) async {
    final response = await dio.post(
      "/auth/login",
      data: {"email": email, "password": password},
    );

    final base = BaseResponse<LoginResponse>.fromJson(
      response.data,
      (data) => LoginResponse.fromJson(data),
    );

    if (!base.isSuccess) {
      throw Exception(base.message);
    }

    return base.data!;
  }

  @override
  Future<LoginResponse> register(
    String email,
    String password,
    String name,
    String phone,
  ) async {
    final response = await dio.post(
      "/auth/register",
      data: {
        "email": email,
        "password": password,
        "fullName": name,
        "phone": phone,
      },
    );

    final base = BaseResponse<LoginResponse>.fromJson(
      response.data,
      (data) => LoginResponse.fromJson(data),
    );

    if (!base.isSuccess) {
      throw Exception(base.message);
    }

    return base.data!;
  }

  @override
  Future<void> logout(String refreshToken) async {
    await dio.post(
      "/auth/logout",
      options: Options(headers: {"Authorization": "Bearer $refreshToken"}),
    );
  }

  @override
  Future<UserModel> getProfile(String token) async {
    final response = await dio.get(
      "/user/profile",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    final base = BaseResponse<UserModel>.fromJson(
      response.data,
      (data) => UserModel.fromJson(data),
    );

    if (!base.isSuccess) {
      throw Exception(base.message);
    }

    return base.data!;
  }

  @override
  Future<List<UserModel>> getUsers() async {
    final response = await dio.get("/users");

    final base = BaseResponse<List<UserModel>>.fromJson(
      response.data,
      (data) => (data as List).map((e) => UserModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess) {
      throw Exception(base.message);
    }

    return base.data!;
  }
}
