import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/service.dart';
import '../repositories/service_repository.dart';

class GetServiceUsecase extends UseCase<Service, String> {
  final ServiceRepository repository;

  GetServiceUsecase(this.repository);

  @override
  Future<Either<Failure, Service>> call(String id) {
    return repository.getService(id);
  }
}
