import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/service.dart';
import '../bloc/service_recommend/service_recommend_bloc.dart';

class RecommendedServicesWidget extends StatefulWidget {
  final String serviceId;

  const RecommendedServicesWidget({super.key, required this.serviceId});

  @override
  State<RecommendedServicesWidget> createState() =>
      _RecommendedServicesWidgetState();
}

class _RecommendedServicesWidgetState extends State<RecommendedServicesWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceRecommendBloc, ServiceRecommendState>(
      builder: (context, state) {
        if (state is ServiceRecommendLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ServiceRecommendError) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Không thể tải gợi ý: ${state.message}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        if (state is ServiceRecommendLoaded) {
          final services = state.services.take(3).toList();

          if (services.isEmpty) {
            return const SizedBox.shrink();
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  'Dịch vụ gợi ý cho bạn',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 210,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    final service = services[index];
                    return _ServiceCard(service: service);
                  },
                ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final Service service;
  const _ServiceCard({required this.service});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(left: 16),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.hardEdge,
        elevation: 2,
        child: InkWell(
          onTap: () {
            // TODO: chuyển sang trang chi tiết dịch vụ
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                service.image ?? '',
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey[200],
                  height: 100,
                  child: const Icon(
                    Icons.image_not_supported,
                    color: Colors.grey,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  service.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    const Icon(Icons.attach_money, size: 14, color: Colors.red),
                    Text(
                      '${service.finalPrice ?? service.price} VND',
                      style: const TextStyle(fontSize: 12),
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
}
