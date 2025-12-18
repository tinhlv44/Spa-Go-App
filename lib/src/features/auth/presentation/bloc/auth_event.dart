import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AppStarted extends AuthEvent {}

class AuthReset extends AuthEvent {}

class LoggedIn extends AuthEvent {
  final String username;
  final String password;

  LoggedIn(this.username, this.password);

  @override
  List<Object?> get props => [username, password];
}

class Register extends AuthEvent {
  final String username;
  final String password;
  final String name;
  final String phone;

  Register(this.username, this.password, this.name, this.phone);

  @override
  List<Object?> get props => [username, password, name, phone];
}

class LoggedOut extends AuthEvent {}

class ChangePasswordRequested extends AuthEvent {
  final String oldPassword;
  final String newPassword;
  ChangePasswordRequested(this.oldPassword, this.newPassword);
}

class ForgotPasswordRequested extends AuthEvent {
  final String email;
  ForgotPasswordRequested(this.email);
}

class SendEmailVerification extends AuthEvent {}

class PhoneVerificationRequested extends AuthEvent {
  final String phoneNumber;
  PhoneVerificationRequested(this.phoneNumber);
}

class GoogleSignInRequested extends AuthEvent {}

class FacebookSignInRequested extends AuthEvent {}

class RefreshTokenRequested extends AuthEvent {}

class GoogleLoggedIn extends AuthEvent {
  final String idToken; // từ Google Sign-In
  GoogleLoggedIn(this.idToken);
}
