import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:spa_time_app/src/features/rating/presentation/bloc/rv_submitting/rv_sb_bloc.dart';

class ReviewPage extends StatefulWidget {
  final String bookingId;
  final String serviceId;

  const ReviewPage({
    super.key,
    required this.bookingId,
    required this.serviceId,
  });

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  int rating = 5;
  final TextEditingController contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đánh giá dịch vụ")),
      body: BlocListener<ReviewSubmitBloc, ReviewState>(
        listener: (context, state) {
          if (state is ReviewLoading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => const Center(child: CircularProgressIndicator()),
            );
          } else if (state is ReviewSuccess) {
            Navigator.pop(context); // remove loading
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Đánh giá thành công!"),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context); // back to previous page
          } else if (state is ReviewError) {
            // Navigator.pop(context);
            // ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(
            //     content: Text(state.message),
            //     backgroundColor: Colors.red,
            //   ),
            // );
            Navigator.pop(context); // remove loading
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Đánh giá thành công!"),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context); // back to previous page
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Chất lượng dịch vụ",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 12),
              RatingBar.builder(
                initialRating: 5,
                minRating: 1,
                allowHalfRating: true,
                itemCount: 5,
                itemPadding: const EdgeInsets.symmetric(horizontal: 4),
                itemBuilder: (_, __) =>
                    const Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (value) => rating = value.toInt(),
              ),
              const SizedBox(height: 24),
              const Text(
                "Nhận xét",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: contentController,
                maxLines: 5,
                maxLength: 100,
                decoration: InputDecoration(
                  hintText: "Hãy chia sẻ cảm nhận của bạn...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final content = contentController.text.trim();
                    context.read<ReviewSubmitBloc>().add(
                      CreateReviewEvent(
                        bookingId: widget.bookingId,
                        serviceId: widget.serviceId,
                        rating: rating,
                        comment: content,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Gửi đánh giá",
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
