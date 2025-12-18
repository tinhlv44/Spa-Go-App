import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/error/failures.dart';
import '../../../domain/entities/staff.dart';
import '../../../domain/usecases/get_staffs_by_serviceid.dart';
import 'staff_event.dart';
import 'staff_state.dart';

class StaffBloc extends Bloc<StaffEvent, StaffState> {
  final GetStaffsByServiceid getStaffsByServiceid;

  StaffBloc({required this.getStaffsByServiceid}) : super(StaffInitial()) {
    on<LoadStaffsByServiceId>(_onLoadStaffsByServiceId);
  }

  Future<void> _onLoadStaffsByServiceId(
    LoadStaffsByServiceId event,
    Emitter<StaffState> emit,
  ) async {
    emit(StaffLoading());

    final Either<Failure, List<Staff>> result = await getStaffsByServiceid(
      event.serviceId,
    );

    result.fold(
      (failure) {
        // Convert failure thành message
        String message = _mapFailureToMessage(failure);
        emit(StaffError(message));
      },
      (staffs) {
        emit(StaffLoaded(staffs));
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    // TODO: tùy chỉnh nếu bạn có nhiều loại Failure
    return failure.message ?? "Đã xảy ra lỗi không xác định";
  }
}
