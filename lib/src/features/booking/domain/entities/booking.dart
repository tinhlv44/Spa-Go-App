import 'package:equatable/equatable.dart';

class Booking extends Equatable {
  final String id;
  final String userId;
  final String serviceId;
  final String bookingDate;
  final String time;
  final String? note;
  final String paymentStatus;
  final String paymentMethod;
  final String? transactionId;
  final int status; // 0: pending, 1: confirmed, 2: canceled
  final bool isRated;
  final double totalPrice;

  const Booking({
    required this.id,
    required this.userId,
    required this.serviceId,
    required this.bookingDate,
    required this.time,
    this.note,
    required this.paymentStatus,
    required this.paymentMethod,
    this.transactionId,
    required this.status,
    required this.isRated,
    required this.totalPrice,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    serviceId,
    bookingDate,
    time,
    note,
    paymentStatus,
    paymentMethod,
    transactionId,
    status,
    isRated,
    totalPrice,
  ];
}
