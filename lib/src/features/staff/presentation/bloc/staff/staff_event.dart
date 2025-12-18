import 'package:equatable/equatable.dart';

abstract class StaffEvent extends Equatable {
  const StaffEvent();

  @override
  List<Object?> get props => [];
}

/// Event lấy danh sách nhân viên theo serviceId
class LoadStaffsByServiceId extends StaffEvent {
  final String serviceId;

  const LoadStaffsByServiceId(this.serviceId);

  @override
  List<Object?> get props => [serviceId];
}
