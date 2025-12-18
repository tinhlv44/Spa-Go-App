import 'package:dartz/dartz.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../entities/favorite.dart';
import '../repositories/favorite_repository.dart';

class GetFavoritesUseCase implements UseCase<List<Favorite>, NoParams> {
  final FavoriteRepository repository;

  GetFavoritesUseCase(this.repository);

  @override
  Future<Either<Failure, List<Favorite>>> call(NoParams params) {
    return repository.getFavorites();
  }
}
