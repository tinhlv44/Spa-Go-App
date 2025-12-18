import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/service.dart';
import '../repositories/service_repository.dart';

class GetRecommendUsecase extends UseCase<List<Service>, String> {
  final ServiceRepository repository;

  GetRecommendUsecase(this.repository);

  @override
  Future<Either<Failure, List<Service>>> call(String params) {
    return repository.getRecommend(params);
  }
}
