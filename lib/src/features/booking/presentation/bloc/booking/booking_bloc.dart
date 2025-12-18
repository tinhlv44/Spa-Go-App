import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spa_time_app/src/core/usecase/usecase.dart';
import 'package:spa_time_app/src/features/booking/domain/usecases/cancel_booking.dart';
import 'package:spa_time_app/src/features/booking/domain/usecases/get_booking_by_user.dart';
import 'booking_event.dart';
import 'booking_state.dart';
import '../../../domain/usecases/create_booking.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final CreateBooking createBooking;
  final GetBookingByUser getBookingByUser;
  final CancelBookingUsecase cancelBookingUsecase;

  BookingBloc({
    required this.createBooking,
    required this.getBookingByUser,
    required this.cancelBookingUsecase,
    //required this.createBooking
  }) : super(BookingInitial()) {
    on<CreateBookingEvent>(_onCreateBooking);
    on<GetBookingsByUserEvent>(_onGetBookingByUser);
    on<CancelBookingEvent>(_onCancelBooking);
  }

  Future<void> _onCreateBooking(
    CreateBookingEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(BookingLoading());
    final result = await createBooking(event.bookingRequest);

    result.fold(
      (failure) => emit(BookingError(failure.toString())),
      (booking) => emit(BookingSuccess(booking)),
    );
  }

  Future<void> _onGetBookingByUser(
    GetBookingsByUserEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(BookingLoading());
    final result = await getBookingByUser(NoParams());

    result.fold(
      (failure) => emit(BookingError(failure.toString())),
      (booking) => emit(GetBookingSuccess(booking)),
    );
  }

  Future<void> _onCancelBooking(
    CancelBookingEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(CancelBookingLoading());
    final result = await cancelBookingUsecase(event.bookingId);

    result.fold(
      (failure) => emit(BookingError(failure.toString())),
      (_) => emit(CancelBookingSuccess()),
    );
  }
}
