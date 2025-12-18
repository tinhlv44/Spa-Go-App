import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../bloc/view_rv.dart/view_rv_bloc.dart';

class ViewReviewPage extends StatefulWidget {
  final String bookingId;
  const ViewReviewPage({super.key, required this.bookingId});

  @override
  State<ViewReviewPage> createState() => _ViewReviewPageState();
}

class _ViewReviewPageState extends State<ViewReviewPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ViewReviewBloc>().add(
        ViewReviewSusscessEvent(bookingId: widget.bookingId),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Xem đánh giá")),
      body: BlocBuilder<ViewReviewBloc, ViewReviewState>(
        builder: (context, state) {
          if (state is ViewReviewLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ViewReviewLoaded) {
            final review = state.review;
            final comment = (review.comment ?? '').length > 100
                ? '${review.comment!.substring(0, 100)}...'
                : (review.comment ?? '');
            final commentLength = (review.comment ?? '').length;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Chất lượng dịch vụ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 12),
                  RatingBarIndicator(
                    rating: review.rating?.toDouble() ?? 0,
                    itemBuilder: (_, __) =>
                        const Icon(Icons.star, color: Colors.amber),
                    itemCount: 5,
                    itemSize: 32,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "Nhận xét",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(comment, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(
                    "$commentLength/100 từ",
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          } else if (state is ViewReviewError) {
            return Center(child: Text(state.message));
          }
          print(state);
          return const SizedBox();
        },
      ),
    );
  }
}
