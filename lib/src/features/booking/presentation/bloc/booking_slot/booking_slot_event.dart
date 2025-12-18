part of 'booking_slot_bloc.dart';

abstract class BookingSlotEvent extends Equatable {
  const BookingSlotEvent();

  @override
  List<Object?> get props => [];
}

class FetchAvailableSlotsEvent extends BookingSlotEvent {
  final String serviceId;
  final DateTime date;

  const FetchAvailableSlotsEvent({required this.serviceId, required this.date});

  @override
  List<Object?> get props => [serviceId, date];
}
