import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/rating.dart';

abstract class ReviewRepository {
  Future<Either<Failure, List<Review>>> getReviews({String? serviceId});
  Future<Either<Failure, Review>> getReviewBooking({String? bookingId});
  Future<Either<Failure, Review>> createReview({
    required String serviceId,
    required String bookingId,
    required int rating,
    String? comment,
  });
  Future<Either<Failure, Review>> updateReview({
    required String reviewId,
    int? rating,
    String? comment,
  });
  Future<Either<Failure, void>> deleteReview(String reviewId);
  Future<Either<Failure, Review>> replyReview({
    required String reviewId,
    required String reply,
  });
}
