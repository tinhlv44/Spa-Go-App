import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/core/error/failures.dart';
import 'package:spa_time_app/src/features/service/domain/entities/service.dart';

abstract class ServiceRepository {
  Future<Either<Failure, List<Service>>> getServices();
  Future<Either<Failure, List<Service>>> getBannerServices();
  Future<Either<Failure, List<Service>>> getServicesByCategory(
    String categoryId,
  );
  Future<Either<Failure, Service>> getService(String id);
  Future<Either<Failure, List<Service>>> getRecommend(String id);

  //serch
  Future<Either<Failure, List<Service>>> searchServices(String query);
  Future<Either<Failure, List<Service>>> recommendServices(String query);
}
