import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/service.dart';
import '../repositories/service_repository.dart';

class GetServicesByCategoryUsecase extends UseCase<List<Service>, String> {
  final ServiceRepository repository;

  GetServicesByCategoryUsecase(this.repository);

  @override
  Future<Either<Failure, List<Service>>> call(String params) {
    return repository.getServicesByCategory(params);
  }
}
