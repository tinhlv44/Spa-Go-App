import 'package:dio/dio.dart';
import 'package:spa_time_app/src/features/auth/data/models/loginresponse_model.dart';
import 'dart:convert';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleLoginService {
  final Dio dio;

  GoogleLoginService(this.dio);
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    serverClientId:
        '123583738244-ts8ss29fiq6ksotn7pmqmoetp17uiubd.apps.googleusercontent.com',
  );

  Future<LoginResponse> signIn(String idToken) async {
    try {
      // final account = await _googleSignIn.signIn();
      if (idToken == null) throw Exception('Người dùng hủy đăng nhập');

      // final auth = await account.authentication;

      final response = await dio.post(
        '/auth/google',
        data: {'idToken': idToken},
      );

      if (response.statusCode == 200) {
        final data = response.data is String
            ? jsonDecode(response.data)
            : response.data;
        return LoginResponse.fromJson(data);
      } else {
        throw Exception('Backend trả về mã lỗi ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Lỗi kết nối: ${e.message}');
    } catch (e) {
      throw Exception('Lỗi đăng nhập Google: $e');
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}
