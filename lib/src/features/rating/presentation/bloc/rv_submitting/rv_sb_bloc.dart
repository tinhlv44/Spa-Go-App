import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/rating.dart';
import '../../../domain/usecases/review_usecases.dart';

abstract class ReviewEvent {}

class GetReviewsEvent extends ReviewEvent {
  final String? serviceId;
  GetReviewsEvent({this.serviceId});
}

class CreateReviewEvent extends ReviewEvent {
  final String serviceId;
  final String bookingId;
  final int rating;
  final String? comment;

  CreateReviewEvent({
    required this.serviceId,
    required this.bookingId,
    required this.rating,
    this.comment,
  });
}

class UpdateReviewEvent extends ReviewEvent {
  final String reviewId;
  final int? rating;
  final String? comment;

  UpdateReviewEvent({required this.reviewId, this.rating, this.comment});
}

class DeleteReviewEvent extends ReviewEvent {
  final String reviewId;

  DeleteReviewEvent(this.reviewId);
}

abstract class ReviewState {}

class ReviewInitial extends ReviewState {}

class ReviewLoading extends ReviewState {}

class ReviewLoaded extends ReviewState {
  final List<Review> reviews;
  ReviewLoaded(this.reviews);
}

class ReviewSuccess extends ReviewState {}

class ReviewError extends ReviewState {
  final String message;
  ReviewError(this.message);
}

class ReviewSubmitBloc extends Bloc<ReviewEvent, ReviewState> {
  final CreateReviewUseCase createReviewUsecase;

  ReviewSubmitBloc({required this.createReviewUsecase})
    : super(ReviewInitial()) {
    // create review
    on<CreateReviewEvent>((event, emit) async {
      emit(ReviewLoading());
      final result = await createReviewUsecase(
        CreateReviewParams(
          serviceId: event.serviceId,
          bookingId: event.bookingId,
          rating: event.rating,
          comment: event.comment,
        ),
      );

      result.fold(
        (failure) => emit(ReviewError(failure.message)),
        (_) => emit(ReviewSuccess()),
      );
    });

    // // update review
    // on<UpdateReviewEvent>((event, emit) async {
    //   emit(ReviewLoading());
    //   final result = await repository.updateReview(
    //     reviewId: event.reviewId,
    //     rating: event.rating,
    //     comment: event.comment,
    //   );

    //   result.fold(
    //     (failure) => emit(ReviewError(failure.message)),
    //     (_) => emit(ReviewSuccess()),
    //   );
    // });

    // // delete review
    // on<DeleteReviewEvent>((event, emit) async {
    //   emit(ReviewLoading());
    //   final result = await repository.deleteReview(event.reviewId);

    //   result.fold(
    //     (failure) => emit(ReviewError(failure.message)),
    //     (_) => emit(ReviewSuccess()),
    //   );
    // });
  }
}
