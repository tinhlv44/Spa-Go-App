part of 'review_bloc.dart';

abstract class ReviewEvent {}

class LoadReviewsEvent extends ReviewEvent {
  final String? serviceId;
  LoadReviewsEvent({this.serviceId});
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
  DeleteReviewEvent({required this.reviewId});
}

class ReplyReviewEvent extends ReviewEvent {
  final String reviewId;
  final String reply;
  ReplyReviewEvent({required this.reviewId, required this.reply});
}
