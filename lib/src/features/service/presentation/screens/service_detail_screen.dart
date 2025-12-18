import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';
import 'package:spa_time_app/theme/app_colors.dart';

import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../rating/presentation/screens.dart/service_review_tab.dart';
import '../../domain/entities/service.dart';
import '../widgets/recommended_services_widget.dart';

class ServiceDetailScreen extends StatelessWidget {
  final Service service;

  const ServiceDetailScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final formatCurrency = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
        bottomNavigationBar: _buildBottomButton(context),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hình ảnh chính
              Image.network(
                service.image ?? '',
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tên dịch vụ
                    Text(
                      service.name,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // ⭐ Hiển thị rating + tổng số đánh giá
                    Row(
                      children: [
                        RatingBarIndicator(
                          rating:
                              service.ratingAverage?.toDouble() ??
                              0.0, // double
                          itemBuilder: (context, index) =>
                              const Icon(Icons.star, color: Colors.amber),
                          itemCount: 5,
                          itemSize: 22,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "(${service.ratingCount} đánh giá)",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.timer, color: Colors.grey[600], size: 20),
                        const SizedBox(width: 4),
                        Text('${service.duration ?? 0} phút'),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.monetization_on,
                          color: Colors.grey[600],
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text(formatCurrency.format(service.price)),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // --- TabBar ---
                    TabBar(
                      labelColor: AppColors.primary,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: AppColors.primary,
                      tabs: const [
                        Tab(text: 'Giới thiệu'),
                        Tab(text: 'Quy trình'),
                        Tab(text: 'Các buổi'),
                        Tab(text: 'Đánh giá'),
                      ],
                    ),

                    // --- Nội dung Tab ---
                    SizedBox(
                      height: 480,
                      child: TabBarView(
                        children: [
                          // 1. Giới thiệu
                          SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    service.description ?? 'Chưa có mô tả',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  const SizedBox(height: 16),
                                  RecommendedServicesWidget(
                                    serviceId: service.id,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // 2. Quy trình
                          service.steps != null && service.steps!.isNotEmpty
                              ? ListView.builder(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8,
                                  ),
                                  itemCount: service.steps!.length,
                                  itemBuilder: (context, index) {
                                    final step = service.steps![index];
                                    return ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor: AppColors.primary,
                                        child: Text('${index + 1}'),
                                      ),
                                      title: Text(step.description),
                                    );
                                  },
                                )
                              : Center(
                                  child: Text(
                                    'Chưa có quy trình cho dịch vụ này',
                                  ),
                                ),

                          // 3. Các buổi
                          service.sessions != null &&
                                  service.sessions!.isNotEmpty
                              ? ListView.builder(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8,
                                  ),
                                  itemCount: service.sessions!.length,
                                  itemBuilder: (context, index) {
                                    final s = service.sessions![index];
                                    return ListTile(
                                      leading: const Icon(
                                        Icons.event_available,
                                      ),
                                      title: Text(s.name),
                                      subtitle: Text(
                                        'Thời gian: ${s.duration} phút\nGiá: ${formatCurrency.format(double.tryParse(s.price) ?? 0)}',
                                      ),
                                    );
                                  },
                                )
                              : Center(
                                  child: Text(
                                    'Dịch vụ này không có lộ trình nhiều buổi',
                                  ),
                                ),

                          // 4. Đánh giá => tách ra widget riêng
                          ServiceReviewTab(serviceId: service.id),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () async {
              final authState = context.read<AuthBloc>().state;
              if (authState is! AuthAuthenticated) {
                final result = await Navigator.pushNamed(context, '/login');
                if (result != true) {
                  Navigator.pushNamed(context, '/booking', arguments: service);
                }
              }
              Navigator.pushNamed(context, '/booking', arguments: service);
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: AppColors.primary,
            ),
            child: const Text(
              'Đặt lịch ngay',
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
