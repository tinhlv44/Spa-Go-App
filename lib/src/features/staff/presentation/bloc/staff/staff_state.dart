import 'package:equatable/equatable.dart';

import '../../../domain/entities/staff.dart';

abstract class StaffState extends Equatable {
  const StaffState();

  @override
  List<Object?> get props => [];
}

/// Khởi tạo
class StaffInitial extends StaffState {}

/// Đang load
class StaffLoading extends StaffState {}

/// Load thành công
class StaffLoaded extends StaffState {
  final List<Staff> staffs;

  const StaffLoaded(this.staffs);

  @override
  List<Object?> get props => [staffs];
}

/// Load thất bại
class StaffError extends StaffState {
  final String message;

  const StaffError(this.message);

  @override
  List<Object?> get props => [message];
}
