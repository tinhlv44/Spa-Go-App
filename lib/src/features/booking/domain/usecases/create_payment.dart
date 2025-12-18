import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/booking_repository.dart';

class CreatePayment implements UseCase<String, String> {
  final BookingRepository repository;

  CreatePayment(this.repository);

  @override
  Future<Either<Failure, String>> call(String bookingId) {
    return repository.createVnPay(bookingId: bookingId, amount: 5000);
  }
}
