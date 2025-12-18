import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/loginresponse_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, LoginResponse>> login(String email, String password);
  Future<Either<Failure, LoginResponse>> register(
    String email,
    String password,
    String name,
    String phone,
  );
  Future<Either<Failure, void>> logout(String refreshToken);
  Future<Either<Failure, LoginResponse>> loginGoogle(String params);
}
