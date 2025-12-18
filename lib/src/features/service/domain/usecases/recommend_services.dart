// domain/usecases/recommend_services.dart
import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/features/service/domain/repositories/service_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/service.dart';

class RecommendServicesUseCase implements UseCase<List<Service>, String> {
  final ServiceRepository repository;

  RecommendServicesUseCase(this.repository);

  @override
  Future<Either<Failure, List<Service>>> call(String query) {
    return repository.recommendServices(query);
  }
}
