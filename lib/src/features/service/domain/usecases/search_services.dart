// domain/usecases/search_services.dart
import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/features/service/domain/repositories/service_repository.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../entities/service.dart';

class SearchServicesUseCase implements UseCase<List<Service>, String> {
  final ServiceRepository repository;

  SearchServicesUseCase(this.repository);

  @override
  Future<Either<Failure, List<Service>>> call(String query) {
    return repository.searchServices(query);
  }
}
