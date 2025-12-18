import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/rating.dart';
import '../../domain/usecases/review_usecases.dart';

part 'review_event.dart';
part 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final GetReviewsUseCase getReviewsUseCase;
  final CreateReviewUseCase createReviewUseCase;
  final UpdateReviewUseCase updateReviewUseCase;
  final DeleteReviewUseCase deleteReviewUseCase;

  ReviewBloc({
    required this.getReviewsUseCase,
    required this.createReviewUseCase,
    required this.updateReviewUseCase,
    required this.deleteReviewUseCase,
  }) : super(ReviewInitial()) {
    on<LoadReviewsEvent>(_onLoadReviews);
    on<CreateReviewEvent>(_onCreateReview);
    on<UpdateReviewEvent>(_onUpdateReview);
    on<DeleteReviewEvent>(_onDeleteReview);
  }

  Future<void> _onLoadReviews(
    LoadReviewsEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    final result = await getReviewsUseCase(
      GetReviewsParams(serviceId: event.serviceId),
    );
    result.fold(
      (failure) => emit(ReviewError(failure.message)),
      (reviews) => emit(ReviewLoaded(reviews)),
    );
  }

  Future<void> _onCreateReview(
    CreateReviewEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    final result = await createReviewUseCase(
      CreateReviewParams(
        serviceId: event.serviceId,
        bookingId: event.bookingId,
        rating: event.rating,
        comment: event.comment,
      ),
    );
    result.fold((failure) => emit(ReviewError(failure.message)), (review) {
      emit(ReviewActionSuccess(review: review));
      add(LoadReviewsEvent(serviceId: event.serviceId));
    });
  }

  Future<void> _onUpdateReview(
    UpdateReviewEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    final result = await updateReviewUseCase(
      UpdateReviewParams(
        reviewId: event.reviewId,
        rating: event.rating,
        comment: event.comment,
      ),
    );
    result.fold(
      (failure) => emit(ReviewError(failure.message)),
      (review) => emit(ReviewActionSuccess(review: review)),
    );
  }

  Future<void> _onDeleteReview(
    DeleteReviewEvent event,
    Emitter<ReviewState> emit,
  ) async {
    emit(ReviewLoading());
    final result = await deleteReviewUseCase(
      DeleteReviewParams(reviewId: event.reviewId),
    );
    result.fold(
      (failure) => emit(ReviewError(failure.message)),
      (_) => emit(ReviewActionSuccess()),
    );
  }
}
