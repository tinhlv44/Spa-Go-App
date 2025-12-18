import 'package:equatable/equatable.dart';

/// Base class for all domain failures (Domain layer)
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];

  @override
  String toString() => '$runtimeType: $message';
}

/// Server (API) failure — e.g., HTTP 500, 400, etc.
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Cache failure — e.g., read/write local data failed.
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// Authentication or authorization failure.
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

/// Network failure — e.g., no internet, timeout, DNS error.
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Lỗi kết nối mạng']);
}

/// Unknown or unexpected error.
class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message);
}
