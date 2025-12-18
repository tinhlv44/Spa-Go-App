/// Các loại Exception dùng ở tầng Data (thường ném ra từ RemoteDataSource)
/// Repository sẽ bắt và chuyển thành Failure.

/// Lỗi chung từ server (thường là 4xx, 5xx)
class ServerException implements Exception {
  final String message;
  final int? statusCode;

  ServerException({this.message = 'Server error', this.statusCode});

  @override
  String toString() => 'ServerException: $message (code: $statusCode)';
}

/// Lỗi kết nối mạng (mất mạng, timeout, DNS,...)
class NetworkException implements Exception {
  final String message;

  NetworkException([this.message = 'Network error']);

  @override
  String toString() => 'NetworkException: $message';
}

/// Lỗi xác thực (token hết hạn, không có quyền)
class AuthException implements Exception {
  final String message;

  AuthException([this.message = 'Unauthorized']);

  @override
  String toString() => 'AuthException: $message';
}

/// Lỗi không xác định (dùng khi không biết lỗi gì)
class UnknownException implements Exception {
  final String message;

  UnknownException([this.message = 'Unknown error']);

  @override
  String toString() => 'UnknownException: $message';
}
