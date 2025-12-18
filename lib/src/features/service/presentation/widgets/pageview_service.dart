import 'package:flutter/material.dart';

import '../../../booking/presentation/widgets/service_card.dart';
import '../../domain/entities/service.dart';

class PageViewService extends StatelessWidget {
  const PageViewService({
    super.key,
    required this.controller,
    required this.services,
  });

  final PageController controller;
  final List<Service> services;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220, // tùy chỉnh theo chiều cao card
      child: PageView.builder(
        controller: controller,
        itemCount: services.length,
        padEnds: false, // 👈 để item trái sát mép
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final service = services[index];

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ServiceCard(
              name: service.name,
              image: service.image ?? '',
              rating: service.ratingAverage ?? 0,
              price: service.price.toInt(),
              duration: service.duration ?? 60,
              isCombo: false,
              onTap: () {
                Navigator.pushNamed(context, '/service', arguments: service);
              },
            ),
          );
        },
      ),
    );
  }
}
