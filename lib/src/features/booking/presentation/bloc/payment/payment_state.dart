abstract class PaymentState {}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentUrlReady extends PaymentState {
  final String paymentUrl;
  PaymentUrlReady(this.paymentUrl);
}

// class PaymentSuccess extends PaymentState {}

// class PaymentFailure extends PaymentState {
//   final String message;
//   PaymentFailure(this.message);
// }

class PaymentSuccess extends PaymentState {
  final String bookingId;
  PaymentSuccess(this.bookingId);
}

class PaymentFailure extends PaymentState {
  final String? errorCode;
  PaymentFailure(this.errorCode);
}
