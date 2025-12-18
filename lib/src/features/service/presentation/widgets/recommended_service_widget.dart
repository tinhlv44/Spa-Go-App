import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spa_time_app/src/features/service/presentation/widgets/pageview_service.dart';
import 'package:spa_time_app/src/features/service/presentation/widgets/pageview_service_loading.dart';

import '../bloc/services/services_bloc.dart';

class RecommendedServiceWidget extends StatelessWidget {
  const RecommendedServiceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServicesBloc, ServiceState>(
      builder: (context, state) {
        // ----- LOADING -----
        if (state is ServiceLoading) {
          return _buildSection(const PageViewServiceLoading());
        }

        // ----- LOADED -----
        if (state is ServicesLoaded) {
          final services = state.services;

          final PageController controller = PageController(
            viewportFraction: 0.70,
          );

          return _buildSection(
            PageViewService(controller: controller, services: services),
          );
        }

        // ----- ERROR -----
        if (state is ServiceError) {
          debugPrint("❌ ServiceError: ${state.message}");

          return _buildSection(const PageViewServiceLoading());
        }

        return const SizedBox.shrink();
      },
    );
  }

  /// Dùng chung layout để tránh lặp code
  Widget _buildSection(Widget child) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 6),
          const Text(
            "Gợi ý cho bạn",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
