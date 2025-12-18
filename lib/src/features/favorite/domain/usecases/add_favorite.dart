import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../repositories/favorite_repository.dart';

class AddFavoriteUseCase implements UseCase<bool, AddFavoriteParams> {
  final FavoriteRepository repository;

  AddFavoriteUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(AddFavoriteParams params) {
    return repository.addFavorite(params.serviceId);
  }
}

class AddFavoriteParams {
  final String serviceId;

  AddFavoriteParams({required this.serviceId});
}
