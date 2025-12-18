import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/features/staff/data/datasources/staff_remote_datasource.dart';
import 'package:spa_time_app/src/features/staff/data/models/staff_model.dart';
import 'package:spa_time_app/src/features/staff/data/models/staff_schedule_model.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/base/base_repository.dart';
import '../../domain/entities/staff.dart';
import '../../domain/repositories/staff_repository.dart';

class StaffRepositoryImpl extends BaseRepository implements StaffRepository {
  final StaffRemoteDataSource remoteDataSource;

  StaffRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<StaffScheduleModel>>> getAllDates(
    String staffId,
  ) {
    return safeCall(() async {
      final models = await remoteDataSource.getAllDates(staffId);
      //final entities = models.map((e) => e.toEntity()).toList();
      return models;
    });
  }

  @override
  Future<Either<Failure, List<Staff>>> getStaffsByServiceId(String serviceId) {
    return safeCall(() async {
      final models = await remoteDataSource.getStaffsByServiceId(serviceId);
      final entities = models.map((e) => e.toEntity()).toList();
      return entities;
    });
  }
}
