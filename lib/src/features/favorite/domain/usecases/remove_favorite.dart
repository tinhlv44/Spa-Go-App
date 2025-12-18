import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../repositories/favorite_repository.dart';

class RemoveFavoriteUseCase implements UseCase<void, RemoveFavoriteParams> {
  final FavoriteRepository repository;

  RemoveFavoriteUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(RemoveFavoriteParams params) {
    return repository.removeFavorite(params.serviceId);
  }
}

class RemoveFavoriteParams {
  final String serviceId;

  RemoveFavoriteParams({required this.serviceId});
}
