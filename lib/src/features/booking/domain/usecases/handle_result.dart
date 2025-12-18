import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/booking_repository.dart';

class VerifyPayment implements UseCase<bool, String> {
  final BookingRepository repository;

  VerifyPayment(this.repository);

  @override
  Future<Either<Failure, bool>> call(String bookingId) {
    return repository.verifyPayment(bookingId);
  }
}
