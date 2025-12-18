import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../data/models/loginresponse_model.dart';
import '../repositories/auth_repository.dart';

class RegisterUsecase implements UseCase<LoginResponse, RegisterParams> {
  final AuthRepository repository;

  RegisterUsecase(this.repository);

  @override
  Future<Either<Failure, LoginResponse>> call(RegisterParams params) {
    return repository.register(
      params.email,
      params.password,
      params.name,
      params.phone,
    );
  }
}

class RegisterParams {
  final String email;
  final String password;
  final String name;
  final String phone;

  RegisterParams({
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
  });
}
