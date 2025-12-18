import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/rating.dart';
import '../repositories/rating_repositories.dart';

class ViewReviewUseCase implements UseCase<Review, ViewReviewParams> {
  final ReviewRepository repository;
  ViewReviewUseCase(this.repository);

  @override
  Future<Either<Failure, Review>> call(ViewReviewParams params) {
    return repository.getReviewBooking(bookingId: params.bookingId);
  }
}

class ViewReviewParams {
  final String? bookingId;
  ViewReviewParams({this.bookingId});
}
