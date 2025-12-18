import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/rating.dart';
import '../../../domain/usecases/view_rv_usecases.dart';

abstract class ViewReviewEvent {}

class ViewReviewSusscessEvent extends ViewReviewEvent {
  final String? bookingId;
  ViewReviewSusscessEvent({this.bookingId});
}

abstract class ViewReviewState {}

class ViewReviewInitial extends ViewReviewState {}

class ViewReviewLoading extends ViewReviewState {}

class ViewReviewLoaded extends ViewReviewState {
  final Review review;
  ViewReviewLoaded(this.review);
}

class ViewReviewError extends ViewReviewState {
  final String message;
  ViewReviewError(this.message);
}

class ViewReviewBloc extends Bloc<ViewReviewEvent, ViewReviewState> {
  final ViewReviewUseCase viewReviewUsecase;

  ViewReviewBloc({required this.viewReviewUsecase})
    : super(ViewReviewInitial()) {
    // create Viewreview
    on<ViewReviewSusscessEvent>((event, emit) async {
      emit(ViewReviewLoading());
      final result = await viewReviewUsecase(
        ViewReviewParams(bookingId: event.bookingId),
      );

      result.fold(
        (failure) => emit(ViewReviewError(failure.message)),
        (data) => emit(ViewReviewLoaded(data)),
      );
    });
  }
}
