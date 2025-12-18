import 'package:dio/dio.dart';
import 'package:spa_time_app/src/features/staff/data/models/staff_model.dart';
import 'package:spa_time_app/src/features/staff/data/models/staff_schedule_model.dart';

import '../../../../core/model/base_response.dart';

abstract class StaffRemoteDataSource {
  Future<List<StaffModel>> getStaffsByServiceId(String serviceId);
  Future<List<StaffScheduleModel>> getAllDates(String staffId);
}

class StaffRemoteDataSourceImpl implements StaffRemoteDataSource {
  final Dio dio;

  StaffRemoteDataSourceImpl(this.dio);

  @override
  Future<List<StaffModel>> getStaffsByServiceId(String serviceId) async {
    final response = await dio.get('/staffs/by-service/$serviceId');
    final base = BaseResponse<List<StaffModel>>.fromJson(
      response.data,
      (json) => (json as List).map((e) => StaffModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess || base.data == null) {
      throw Exception(base.message);
    }
    return base.data!;
  }

  @override
  Future<List<StaffScheduleModel>> getAllDates(String staffId) async {
    final response = await dio.get('/staff-schedule/$staffId');
    final base = BaseResponse<List<StaffScheduleModel>>.fromJson(
      response.data,
      (json) =>
          (json as List).map((e) => StaffScheduleModel.fromJson(e)).toList(),
    );

    if (!base.isSuccess || base.data == null) {
      throw Exception(base.message);
    }
    return base.data!;
  }
}
