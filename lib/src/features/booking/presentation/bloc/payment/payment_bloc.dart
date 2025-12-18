import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spa_time_app/src/features/booking/domain/usecases/create_payment.dart';

import '../../../domain/usecases/handle_result.dart';
import 'payment_event.dart';
import 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final CreatePayment createPayment;
  final VerifyPayment verifyPayment;

  PaymentBloc({required this.createPayment, required this.verifyPayment})
    : super(PaymentInitial()) {
    on<CreateVnPayPayment>(_createPayment);
    on<VnPayResultReceived>(_handleResult);
    on<PaymentSuccessEvent>((event, emit) {
      emit(PaymentSuccess(event.bookingId));
    });

    on<PaymentFailedEvent>((event, emit) {
      emit(PaymentFailure(event.errorCode));
    });
  }

  Future<void> _createPayment(
    CreateVnPayPayment event,
    Emitter<PaymentState> emit,
  ) async {
    emit(PaymentLoading());
    final result = await createPayment(event.bookingId);

    result.fold(
      (failure) => emit(PaymentFailure(failure.toString())),
      (url) => emit(PaymentUrlReady(url)),
    );
  }

  Future<void> _handleResult(
    VnPayResultReceived event,
    Emitter<PaymentState> emit,
  ) async {
    final result = await verifyPayment(event.bookingId);
    result.fold(
      (failure) => emit(PaymentFailure(failure.toString())),
      (paid) => paid == true
          ? emit(PaymentSuccess(event.bookingId))
          : emit(PaymentFailure('Thanh toán chưa thành công')),
    );
  }
}
