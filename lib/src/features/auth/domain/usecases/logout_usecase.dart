import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class LogoutUseCase extends UseCase<void, LogoutParams> {
  final AuthRepository repository;
  LogoutUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(LogoutParams params) {
    return repository.logout(params.refreshToken);
  }
}

class LogoutParams {
  final String refreshToken;
  LogoutParams({required this.refreshToken});
}
