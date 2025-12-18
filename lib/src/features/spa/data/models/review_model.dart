import '../../domain/entities/review.dart';

class ReviewModel extends Review {
  const ReviewModel({
    required super.id,
    required super.userId,
    required super.spaId,
    super.serviceId,
    required super.rating,
    required super.comment,
    required super.createdAt,
    super.ownerReply,
    super.replyAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      spaId: json['spaId'] ?? '',
      serviceId: json['serviceId'],
      rating: json['rating'] ?? 0,
      comment: json['comment'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      ownerReply: json['ownerReply'],
      replyAt: json['replyAt'] != null
          ? DateTime.tryParse(json['replyAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "userId": userId,
    "spaId": spaId,
    "serviceId": serviceId,
    "rating": rating,
    "comment": comment,
    "createdAt": createdAt.toIso8601String(),
    "ownerReply": ownerReply,
    "replyAt": replyAt?.toIso8601String(),
  };
}
