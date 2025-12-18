import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/booking_repository.dart';

class CancelBookingUsecase implements UseCase<void, String> {
  final BookingRepository repository;

  CancelBookingUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(String params) {
    return repository.cancelBooking(params);
  }
}
