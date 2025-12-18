import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/core/error/failures.dart';

import '../../data/models/staff_schedule_model.dart';
import '../entities/staff.dart';

abstract class StaffRepository {
  Future<Either<Failure, List<Staff>>> getStaffsByServiceId(String serviceId);
  Future<Either<Failure, List<StaffScheduleModel>>> getAllDates(String staffId);
}
