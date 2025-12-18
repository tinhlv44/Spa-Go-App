import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/google_login_service.dart';
import '../models/loginresponse_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final GoogleLoginService googleLoginService;

  AuthRepositoryImpl(this.remoteDataSource, this.googleLoginService);

  @override
  Future<Either<Failure, LoginResponse>> login(
    String email,
    String password,
  ) async {
    try {
      final user = await remoteDataSource.login(email, password);
      return Right(user);
    } catch (_) {
      return Left(ServerFailure('Lỗi server'));
    }
  }

  @override
  Future<Either<Failure, LoginResponse>> register(
    String email,
    String password,
    String name,
    String phone,
  ) async {
    try {
      final user = await remoteDataSource.register(
        email,
        password,
        name,
        phone,
      );
      return Right(user);
    } catch (_) {
      return Left(ServerFailure('Lỗi server'));
    }
  }

  @override
  Future<Either<Failure, void>> logout(String refreshToken) async {
    try {
      await remoteDataSource.logout(refreshToken);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, LoginResponse>> loginGoogle(String params) async {
    try {
      final result = await googleLoginService.signIn(
        params,
      ); // Trả về LoginResponse
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
