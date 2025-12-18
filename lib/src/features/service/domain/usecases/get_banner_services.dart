import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/service.dart';
import '../repositories/service_repository.dart';

class GetBannerServices extends UseCase<List<Service>, NoParams> {
  final ServiceRepository repository;

  GetBannerServices(this.repository);

  @override
  Future<Either<Failure, List<Service>>> call(NoParams params) {
    return repository.getBannerServices();
  }
}
