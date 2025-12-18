import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/rating.dart';
import '../../domain/repositories/rating_repositories.dart';
import '../datasources/review_remote_data_source.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewRemoteDataSource remoteDataSource;
  ReviewRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Review>>> getReviews({String? serviceId}) async {
    try {
      final result = await remoteDataSource.getReviews(serviceId: serviceId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Review>> createReview({
    required String serviceId,
    required String bookingId,
    required int rating,
    String? comment,
  }) async {
    try {
      final result = await remoteDataSource.createReview(
        serviceId: serviceId,
        bookingId: bookingId,
        rating: rating,
        comment: comment,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Review>> updateReview({
    required String reviewId,
    int? rating,
    String? comment,
  }) async {
    try {
      final result = await remoteDataSource.updateReview(
        reviewId: reviewId,
        rating: rating,
        comment: comment,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteReview(String reviewId) async {
    try {
      await remoteDataSource.deleteReview(reviewId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Review>> replyReview({
    required String reviewId,
    required String reply,
  }) async {
    try {
      final result = await remoteDataSource.replyReview(
        reviewId: reviewId,
        reply: reply,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Review>> getReviewBooking({String? bookingId}) async {
    try {
      final result = await remoteDataSource.getReviewBooking(
        bookingId: bookingId,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
