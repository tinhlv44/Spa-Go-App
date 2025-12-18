import 'package:spa_time_app/src/features/auth/data/models/user_model.dart';

import '../../../service/data/models/service_model.dart';
import '../../domain/entities/rating.dart';

class ReviewModel extends Review {
  ReviewModel({
    required super.id,
    required super.user,
    required super.service,
    required super.bookingId,
    required super.rating,
    super.comment,
    super.reply,
    required super.isActive,
    required super.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    final serviceJson = json['service'] as Map<String, dynamic>? ?? {};
    return ReviewModel(
      id: json['_id'] ?? '',
      user: json['user'] is String
          ? json['user']
          : UserModel.fromJson(json['user']),
      service: ServiceModel.fromJson(serviceJson),
      bookingId: json['booking'] is Map
          ? json['booking']['_id']
          : json['booking'] ?? '',
      rating: (json['rating'] ?? 0).toInt(),
      comment: json['comment'],
      reply: json['reply'],
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  // Map<String, dynamic> toJson() {
  //   return {
  //     '_id': id,
  //     'user': userId,
  //     'service': service.toJson(),
  //     'booking': bookingId,
  //     'rating': rating,
  //     'comment': comment,
  //     'reply': reply,
  //     'isActive': isActive,
  //     'createdAt': createdAt.toIso8601String(),
  //   };
  // }
}
