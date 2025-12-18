import 'package:equatable/equatable.dart';
import '../../../data/models/create_booking_request.dart';

abstract class BookingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreateBookingEvent extends BookingEvent {
  final CreateBookingRequest bookingRequest;

  CreateBookingEvent({required this.bookingRequest});

  @override
  List<Object?> get props => [bookingRequest];
}

class CancelBookingEvent extends BookingEvent {
  final String bookingId;

  CancelBookingEvent({required this.bookingId});

  @override
  List<Object?> get props => [bookingId];
}

class GetBookingsByUserEvent extends BookingEvent {}
