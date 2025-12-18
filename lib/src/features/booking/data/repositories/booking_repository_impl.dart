import 'package:dartz/dartz.dart';
import 'package:spa_time_app/src/features/booking/data/models/booking_model.dart';
import 'package:spa_time_app/src/features/booking/data/models/create_booking_request.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_remote_datasource.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource remoteDataSource;

  BookingRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, Booking>> createBooking(
    CreateBookingRequest bookingreq,
  ) async {
    try {
      final result = await remoteDataSource.createBooking(bookingreq);
      return Right(result.toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookingModel>>> getBookingByUser() async {
    try {
      final result = await remoteDataSource.getBookingByUser();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelBooking(String bookingId) async {
    try {
      final result = await remoteDataSource.cancelBooking(bookingId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> createPayment(String bookingId) {
    // TODO: implement createPayment
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, String>> createVnPay({
    required String bookingId,
    required double amount,
  }) async {
    try {
      final result = await remoteDataSource.createVnPay(
        bookingId: bookingId,
        amount: amount,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyPayment(String bookingId) async {
    try {
      final result = await remoteDataSource.verifyPayment(bookingId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // @override
  // Future<Either<Failure, String>> createPayment(String bookingId) async {
  //   try {
  //     final result = await remoteDataSource.createPayment(bookingId);
  //     return Right(result);
  //   } catch (e) {
  //     return Left(ServerFailure(e.toString()));
  //   }
  // }
}
