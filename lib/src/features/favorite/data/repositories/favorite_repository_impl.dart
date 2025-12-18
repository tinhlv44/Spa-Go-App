import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../datasources/favorite_remote_data_source.dart';
import '../../domain/entities/favorite.dart';
import '../../domain/repositories/favorite_repository.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteRemoteDataSource remoteDataSource;

  FavoriteRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Favorite>>> getFavorites() async {
    try {
      final result = await remoteDataSource.getFavorites();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> addFavorite(String serviceId) async {
    try {
      final result = await remoteDataSource.addFavorite(serviceId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeFavorite(String serviceId) async {
    try {
      await remoteDataSource.removeFavorite(serviceId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
