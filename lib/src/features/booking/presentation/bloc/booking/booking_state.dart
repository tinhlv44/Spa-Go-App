import 'package:equatable/equatable.dart';
import 'package:spa_time_app/src/features/booking/data/models/booking_model.dart';
import '../../../domain/entities/booking.dart';

abstract class BookingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class CancelBookingLoading extends BookingState {}

class BookingSuccess extends BookingState {
  final Booking booking;
  BookingSuccess(this.booking);

  @override
  List<Object?> get props => [booking];
}

class CancelBookingSuccess extends BookingState {}

class GetBookingSuccess extends BookingState {
  final List<BookingModel> bookings;
  GetBookingSuccess(this.bookings);

  @override
  List<Object?> get props => [bookings];
}

class BookingError extends BookingState {
  final String message;
  BookingError(this.message);

  @override
  List<Object?> get props => [message];
}
