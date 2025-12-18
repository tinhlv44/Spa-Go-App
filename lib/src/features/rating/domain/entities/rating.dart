import 'package:equatable/equatable.dart';

class Review extends Equatable {
  final String id;
  final dynamic user;
  final dynamic service;
  final String bookingId;
  final int rating;
  final String? comment;
  final String? reply; // phản hồi của spa owner
  final bool isActive;
  final DateTime createdAt;

  const Review({
    required this.id,
    required this.user,
    required this.service,
    required this.bookingId,
    required this.rating,
    this.comment,
    this.reply,
    required this.isActive,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    user,
    service,
    bookingId,
    rating,
    comment,
    reply,
    isActive,
    createdAt,
  ];
}
