import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/rating.dart';
import '../repositories/rating_repositories.dart';

// Get all reviews
class GetReviewsUseCase implements UseCase<List<Review>, GetReviewsParams> {
  final ReviewRepository repository;
  GetReviewsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Review>>> call(GetReviewsParams params) {
    return repository.getReviews(serviceId: params.serviceId);
  }
}

class GetReviewsParams {
  final String? serviceId;
  GetReviewsParams({this.serviceId});
}

// Create review
class CreateReviewUseCase implements UseCase<Review, CreateReviewParams> {
  final ReviewRepository repository;
  CreateReviewUseCase(this.repository);

  @override
  Future<Either<Failure, Review>> call(CreateReviewParams params) {
    return repository.createReview(
      serviceId: params.serviceId,
      bookingId: params.bookingId,
      rating: params.rating,
      comment: params.comment,
    );
  }
}

class CreateReviewParams {
  final String serviceId;
  final String bookingId;
  final int rating;
  final String? comment;

  CreateReviewParams({
    required this.serviceId,
    required this.bookingId,
    required this.rating,
    this.comment,
  });
}

// Update review
class UpdateReviewUseCase implements UseCase<Review, UpdateReviewParams> {
  final ReviewRepository repository;
  UpdateReviewUseCase(this.repository);

  @override
  Future<Either<Failure, Review>> call(UpdateReviewParams params) {
    return repository.updateReview(
      reviewId: params.reviewId,
      rating: params.rating,
      comment: params.comment,
    );
  }
}

class UpdateReviewParams {
  final String reviewId;
  final int? rating;
  final String? comment;

  UpdateReviewParams({required this.reviewId, this.rating, this.comment});
}

// Delete review
class DeleteReviewUseCase implements UseCase<void, DeleteReviewParams> {
  final ReviewRepository repository;
  DeleteReviewUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteReviewParams params) {
    return repository.deleteReview(params.reviewId);
  }
}

class DeleteReviewParams {
  final String reviewId;
  DeleteReviewParams({required this.reviewId});
}

// Reply review
class ReplyReviewUseCase implements UseCase<Review, ReplyReviewParams> {
  final ReviewRepository repository;
  ReplyReviewUseCase(this.repository);

  @override
  Future<Either<Failure, Review>> call(ReplyReviewParams params) {
    return repository.replyReview(
      reviewId: params.reviewId,
      reply: params.reply,
    );
  }
}

class ReplyReviewParams {
  final String reviewId;
  final String reply;
  ReplyReviewParams({required this.reviewId, required this.reply});
}
