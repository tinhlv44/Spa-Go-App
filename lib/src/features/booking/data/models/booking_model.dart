// models/booking_model.dart
import '../../domain/entities/booking.dart';
import '../../domain/entities/booking_user.dart';
import '../../domain/entities/booking_service.dart';

class BookingModel {
  final String id;
  final dynamic user; // String or BookingUser
  final dynamic service; // String or BookingService
  final String bookingDate;
  final String time;
  final String? note;
  final String paymentStatus;
  final String paymentMethod;
  final String status;
  final bool isRated;
  final double totalPrice;
  final String? transactionId;

  BookingModel({
    required this.id,
    required this.user,
    required this.service,
    required this.bookingDate,
    required this.time,
    this.note,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.status,
    required this.isRated,
    required this.totalPrice,
    this.transactionId,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['_id'] ?? json['id'],
      user: json['user'] is String
          ? json['user']
          : BookingUser.fromJson(json['user']),
      service: json['service'] is String
          ? json['service']
          : BookingService.fromJson(json['service']),
      bookingDate: json['bookingDate'],
      time: json['time'],
      note: json['note'],
      paymentStatus: json['paymentStatus'],
      paymentMethod: json['paymentMethod'],
      status: json['status'],
      isRated: json['isRated'] ?? false,
      totalPrice: (json['totalPrice'] as num).toDouble(),
      transactionId: json['transactionId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user is String ? user : (user as BookingUser).id,
      'service': service is String ? service : (service as BookingService).id,
      'bookingDate': bookingDate,
      'time': time,
      'note': note,
      'paymentStatus': paymentStatus,
      'paymentMethod': paymentMethod,
      'status': status,
      'isRated': isRated,
      'totalPrice': totalPrice,
      'transactionId': transactionId,
    };
  }

  Booking toEntity() {
    return Booking(
      id: id,
      userId: user is String ? user : (user as BookingUser).id,
      serviceId: service is String ? service : (service as BookingService).id,
      bookingDate: bookingDate,
      time: time,
      note: note,
      paymentStatus: paymentStatus,
      paymentMethod: paymentMethod,
      status: _statusStringToInt(status),
      isRated: isRated,
      totalPrice: totalPrice,
      transactionId: transactionId,
    );
  }

  static int _statusStringToInt(String status) {
    switch (status) {
      case 'pending':
        return 0;
      case 'confirmed':
        return 1;
      case 'completed':
        return 2;
      case 'cancelled':
        return 3;
      default:
        return 0;
    }
  }
}
