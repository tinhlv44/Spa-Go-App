class Review {
  final String id;
  final String userId;
  final String spaId;
  final String? serviceId; // null nếu đánh giá chung spa
  final int rating; // 1-5
  final String comment;
  final DateTime createdAt;
  final String? ownerReply;
  final DateTime? replyAt;

  const Review({
    required this.id,
    required this.userId,
    required this.spaId,
    this.serviceId,
    required this.rating,
    required this.comment,
    required this.createdAt,
    this.ownerReply,
    this.replyAt,
  });
}
