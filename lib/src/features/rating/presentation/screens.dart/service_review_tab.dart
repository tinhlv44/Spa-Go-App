import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../rating/presentation/widgets/rating_item.dart';
import '../bloc/review_bloc.dart';

class ServiceReviewTab extends StatefulWidget {
  final String serviceId;
  const ServiceReviewTab({super.key, required this.serviceId});

  @override
  State<ServiceReviewTab> createState() => _ServiceReviewTabState();
}

class _ServiceReviewTabState extends State<ServiceReviewTab> {
  late ReviewBloc reviewBloc;

  @override
  void initState() {
    super.initState();
    reviewBloc = context.read<ReviewBloc>();
    reviewBloc.add(LoadReviewsEvent(serviceId: widget.serviceId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewBloc, ReviewState>(
      builder: (context, state) {
        if (state is ReviewLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ReviewError) {
          return Center(child: Text(state.message));
        } else if (state is ReviewLoaded) {
          final reviews = state.reviews;
          if (reviews.isEmpty) {
            return const Center(child: Text('Chưa có đánh giá nào.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(8),
            itemCount: reviews.length,
            separatorBuilder: (_, __) =>
                const Divider(height: 1, color: Colors.grey),
            itemBuilder: (context, index) {
              return RatingItem(rating: reviews[index]);
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
