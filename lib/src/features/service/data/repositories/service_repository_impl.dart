import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/base/base_repository.dart';
import '../../domain/entities/service.dart';
import '../../domain/repositories/service_repository.dart';
import '../datasources/service_remote_datasource.dart';

class ServiceRepositoryImpl extends BaseRepository
    implements ServiceRepository {
  final ServiceRemoteDataSource remoteDataSource;

  ServiceRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Service>>> getServices() {
    return safeCall(() async {
      final models = await remoteDataSource.getAllServices();
      final entities = models.map((e) => e.toEntity()).toList();
      return entities;
    });
  }

  @override
  Future<Either<Failure, List<Service>>> getBannerServices() {
    return safeCall(() async {
      final models = await remoteDataSource.getAllBannerServices();
      final entities = models.map((e) => e.toEntity()).toList();
      return entities;
    });
  }

  @override
  Future<Either<Failure, Service>> getService(String id) {
    return safeCall(() async {
      final service = await remoteDataSource.getServiceById(id);
      return service.toEntity();
    });
  }

  @override
  Future<Either<Failure, List<Service>>> getServicesByCategory(
    String categoryId,
  ) {
    return safeCall(() async {
      final models = await remoteDataSource.getServicesByCategory(categoryId);
      final entities = models.map((e) => e.toEntity()).toList();
      return entities;
    });
  }

  @override
  Future<Either<Failure, List<Service>>> getRecommend(String id) {
    return safeCall(() async {
      final models = await remoteDataSource.getRecommend(id);
      final entities = models.map((e) => e.toEntity()).toList();
      return entities;
    });
  }

  @override
  Future<Either<Failure, List<Service>>> searchServices(String query) async {
    try {
      final result = await remoteDataSource.searchServices(query);
      return Right(result.map((e) => e.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Service>>> recommendServices(String query) async {
    try {
      final result = await remoteDataSource.recommendServices(query);
      return Right(result.map((e) => e.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
