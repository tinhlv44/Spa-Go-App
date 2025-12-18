import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/features/booking/data/models/booking_model.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/booking_repository.dart';

class GetBookingByUser implements UseCase<List<BookingModel>, NoParams> {
  final BookingRepository repository;

  GetBookingByUser(this.repository);

  @override
  Future<Either<Failure, List<BookingModel>>> call(NoParams params) {
    return repository.getBookingByUser();
  }
}
