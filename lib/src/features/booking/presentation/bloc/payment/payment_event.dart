abstract class PaymentEvent {}

class CreateVnPayPayment extends PaymentEvent {
  final double amount;
  final String bookingId;

  CreateVnPayPayment({required this.amount, required this.bookingId});
}

class VnPayResultReceived extends PaymentEvent {
  final bool success;
  final String bookingId;

  VnPayResultReceived({required this.success, required this.bookingId});
}

class PaymentSuccessEvent extends PaymentEvent {
  final String bookingId;

  PaymentSuccessEvent({required this.bookingId});
}

class PaymentFailedEvent extends PaymentEvent {
  final String? bookingId;
  final String? errorCode;

  PaymentFailedEvent({this.bookingId, this.errorCode});
}
