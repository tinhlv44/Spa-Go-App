import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/favorite.dart';

abstract class FavoriteRepository {
  Future<Either<Failure, List<Favorite>>> getFavorites();
  Future<Either<Failure, bool>> addFavorite(String serviceId);
  Future<Either<Failure, void>> removeFavorite(String serviceId);
}
