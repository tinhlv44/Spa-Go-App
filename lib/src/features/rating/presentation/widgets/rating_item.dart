import 'package:flutter/material.dart';
import 'package:spa_time_app/src/features/auth/domain/entities/user.dart';
import 'package:spa_time_app/src/features/rating/domain/entities/rating.dart';

class RatingItem extends StatelessWidget {
  final Review rating;

  const RatingItem({super.key, required this.rating});
  @override
  Widget build(BuildContext context) {
    final user = rating.user as User;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      margin: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: user.avatar == ''
                    ? const AssetImage("assets/images/logo.png")
                    : NetworkImage(user.avatar!),
                radius: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.fullName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: List.generate(
                        5,
                        (index) => Icon(
                          index < rating.rating
                              ? Icons.star
                              : Icons.star_border,
                          color: Colors.amber,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Comment của khách
          Text(
            rating.comment!,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),

          // Nếu có phản hồi spa thì hiển thị
          if (rating.reply != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Phản hồi từ Spa:",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    rating.reply!,
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
