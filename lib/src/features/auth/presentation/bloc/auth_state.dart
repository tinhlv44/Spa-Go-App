import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final String userId;
  final String username;
  final String role;

  AuthAuthenticated(this.userId, this.username, this.role);

  @override
  List<Object?> get props => [username];
}

class AuthUnauthenticated extends AuthState {
  final String? error;
  final String? type;

  AuthUnauthenticated({this.error, this.type});

  @override
  List<Object?> get props => [error ?? ''];
}

class ChangePasswordSuccess extends AuthState {}

class ChangePasswordFailure extends AuthState {
  final String message;
  ChangePasswordFailure(this.message);
}

class ForgotPasswordEmailSent extends AuthState {}

class ForgotPasswordFailure extends AuthState {
  final String message;
  ForgotPasswordFailure(this.message);
}

class EmailVerificationSent extends AuthState {}

class EmailVerified extends AuthState {}

class EmailVerificationFailure extends AuthState {
  final String message;
  EmailVerificationFailure(this.message);
}

class PhoneVerificationCodeSent extends AuthState {}

class PhoneVerificationSuccess extends AuthState {}

class PhoneVerificationFailure extends AuthState {
  final String message;
  PhoneVerificationFailure(this.message);
}

class RefreshTokenSuccess extends AuthState {}

class RefreshTokenFailure extends AuthState {}
