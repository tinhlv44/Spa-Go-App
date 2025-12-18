import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spa_time_app/src/core/model/base_response.dart';

class ApiClient {
  static final ApiClient instance = ApiClient._internal();
  late Dio dio;

  static const baseUrl = 'http://10.0.2.2:3000';
  // static const baseUrl = 'https://3cfb4c535385.ngrok-free.app';

  bool _isRefreshing = false;
  List<void Function()> _retryQueue = [];

  ApiClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {"Content-Type": "application/json"},
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('accessToken');

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          print("👉 Request: ${options.method} ${options.uri}");
          return handler.next(options);
        },
        onResponse: (response, handler) {
          print(
            "✅ Response: ${response.statusCode} ${response.requestOptions.uri}",
          );
          return handler.next(response);
        },
        onError: (error, handler) async {
          print("❌ Error: ${error.response?.statusCode} - ${error.message}");

          if (error.response?.statusCode == 401) {
            final prefs = await SharedPreferences.getInstance();
            final refreshToken = prefs.getString('refreshToken');

            if (refreshToken == null) {
              await _clearTokens();
              return handler.next(error);
            }

            final requestOptions = error.requestOptions;

            // Nếu đang refresh → xếp request vào hàng đợi
            if (_isRefreshing) {
              _retryQueue.add(() async {
                requestOptions.headers['Authorization'] =
                    'Bearer ${prefs.getString('accessToken')}';

                final retryDio = Dio();
                final retryResponse = await retryDio.fetch(requestOptions);
                handler.resolve(retryResponse);
              });
              return;
            }

            _isRefreshing = true;

            final refreshed = await _refreshToken();

            _isRefreshing = false;

            if (refreshed) {
              // Chạy các request đang đợi
              for (var callback in _retryQueue) {
                callback();
              }
              _retryQueue.clear();

              // Retry request hiện tại
              requestOptions.headers['Authorization'] =
                  'Bearer ${prefs.getString('accessToken')}';
              final retryDio = Dio();
              final retryResponse = await retryDio.fetch(requestOptions);

              return handler.resolve(retryResponse);
            } else {
              await _clearTokens();
            }
          }

          return handler.next(error);
        },
      ),
    );
  }

  Future<BaseResponse<T>> request<T>(
    Future<Response> Function() call, {
    T Function(dynamic)? fromJsonT,
  }) async {
    try {
      final response = await call();
      final base = BaseResponse<T>.fromJson(response.data, fromJsonT);
      if (!base.isSuccess) throw Exception(base.message);
      return base;
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? e.message);
    }
  }

  Future<bool> _refreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    final refreshToken = prefs.getString('refreshToken');

    if (refreshToken == null) return false;

    try {
      final refreshDio = Dio(BaseOptions(baseUrl: baseUrl));

      final response = await refreshDio.post(
        '/auth/refresh',
        data: {'refreshToken': refreshToken},
      );

      final accessToken = response.data['accessToken'];
      final newRefresh = response.data['refreshToken'];

      if (accessToken != null && newRefresh != null) {
        await prefs.setString('accessToken', accessToken);
        await prefs.setString('refreshToken', newRefresh);
        print("🔄 Refresh token thành công!");
        return true;
      }
    } catch (e) {
      print("⚠️ Refresh token lỗi: $e");
    }

    return false;
  }

  Future<void> _clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('accessToken');
    await prefs.remove('refreshToken');
    await prefs.remove('username');
  }
}
