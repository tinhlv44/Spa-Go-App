import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../features/service/domain/entities/service.dart';
import '../../../features/service/presentation/bloc/banner/banner_service_bloc.dart';

class SliderSection extends StatelessWidget {
  const SliderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BannerServiceBloc, BannerServiceState>(
      builder: (context, state) {
        if (state is BannerServiceLoading) {
          return const SizedBox(
            height: 180,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is BannerServiceLoaded) {
          if (state.services.isEmpty) {
            return const SizedBox.shrink();
          }

          return _buildSlider(context, state.services);
        }

        if (state is BannerServiceError) {
          return const SizedBox.shrink();
        }

        // Initial → trigger load
        context.read<BannerServiceBloc>().add(LoadBannerServicesEvent());

        return const SizedBox(
          height: 180,
          child: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildSlider(BuildContext context, List<Service> services) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 180,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.9,
      ),
      items: services.map((service) {
        final bannerUrl = service.banner; // hoặc service.banner

        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/service', arguments: service);
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  bannerUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.image, size: 48),
                  ),
                ),

                // Overlay nhẹ cho chữ (optional)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [Colors.black54, Colors.transparent],
                      ),
                    ),
                    child: Text(
                      service.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
