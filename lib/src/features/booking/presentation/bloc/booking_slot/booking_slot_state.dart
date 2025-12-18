part of 'booking_slot_bloc.dart';

abstract class BookingSlotState extends Equatable {
  const BookingSlotState();

  @override
  List<Object?> get props => [];
}

class BookingSlotInitial extends BookingSlotState {}

class BookingSlotLoading extends BookingSlotState {}

class BookingSlotLoaded extends BookingSlotState {
  final List<TimeSlot> slots;

  const BookingSlotLoaded(this.slots);

  @override
  List<Object?> get props => [slots];
}

class BookingSlotError extends BookingSlotState {
  final String message;

  const BookingSlotError(this.message);

  @override
  List<Object?> get props => [message];
}
