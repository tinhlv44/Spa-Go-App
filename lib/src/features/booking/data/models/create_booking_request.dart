class CreateBookingRequest {
  final String userId;
  final String serviceId;
  final String bookingDate;
  final String time;
  final String? note;
  final double totalPrice;
  final String paymentMethod;

  CreateBookingRequest({
    required this.userId,
    required this.serviceId,
    required this.bookingDate,
    required this.time,
    this.note,
    required this.totalPrice,
    required this.paymentMethod,
  });

  Map<String, dynamic> toJson() {
    return {
      'user': userId,
      'service': serviceId,
      'bookingDate': bookingDate,
      'time': time,
      if (note != null) 'note': note,
      'totalPrice': totalPrice,
      'paymentMethod': paymentMethod,
    };
  }
}
