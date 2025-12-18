import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../data/models/loginresponse_model.dart';
import '../repositories/auth_repository.dart';

class LoginGoogleUsecase implements UseCase<LoginResponse, String> {
  final AuthRepository repository;
  LoginGoogleUsecase(this.repository);

  @override
  Future<Either<Failure, LoginResponse>> call(String params) {
    return repository.loginGoogle(params);
  }
}
