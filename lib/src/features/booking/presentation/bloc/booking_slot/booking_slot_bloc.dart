import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/time_slot.dart';
import '../../../domain/repositories/booking_slot_repository.dart';

part 'booking_slot_event.dart';
part 'booking_slot_state.dart';

class BookingSlotBloc extends Bloc<BookingSlotEvent, BookingSlotState> {
  final BookingSlotRepository repository;

  BookingSlotBloc(this.repository) : super(BookingSlotInitial()) {
    on<FetchAvailableSlotsEvent>(_onFetchAvailableSlots);
  }

  Future<void> _onFetchAvailableSlots(
    FetchAvailableSlotsEvent event,
    Emitter<BookingSlotState> emit,
  ) async {
    emit(BookingSlotLoading());
    try {
      final slots = await repository.getAvailableSlots(
        event.serviceId,
        event.date,
      );
      emit(BookingSlotLoaded(slots));
    } catch (e) {
      emit(BookingSlotError("Không thể tải khung giờ. Vui lòng thử lại."));
    }
  }
}
