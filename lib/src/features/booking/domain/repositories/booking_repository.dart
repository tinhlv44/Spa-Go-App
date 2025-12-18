import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/features/booking/data/models/booking_model.dart';
import 'package:spa_time_app/src/features/booking/data/models/create_booking_request.dart';
import '../../../../core/error/failures.dart';
import '../entities/booking.dart';

abstract class BookingRepository {
  Future<Either<Failure, Booking>> createBooking(
    CreateBookingRequest bookingreq,
  );
  Future<Either<Failure, List<BookingModel>>> getBookingByUser();
  Future<Either<Failure, void>> cancelBooking(String bookingId);
  Future<Either<Failure, String>> createPayment(String bookingId);
  Future<Either<Failure, String>> createVnPay({
    required String bookingId,
    required double amount,
  });

  Future<Either<Failure, bool>> verifyPayment(String bookingId);
}
