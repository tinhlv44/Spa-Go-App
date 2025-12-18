import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/features/staff/domain/repositories/staff_repository.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/staff.dart';

// Get all reviews
class GetStaffsByServiceid implements UseCase<List<Staff>, String> {
  final StaffRepository repository;
  GetStaffsByServiceid(this.repository);

  @override
  Future<Either<Failure, List<Staff>>> call(String params) {
    return repository.getStaffsByServiceId(params);
  }
}
