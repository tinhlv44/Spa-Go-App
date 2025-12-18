import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spa_time_app/src/features/service/presentation/widgets/pageview_service.dart';

import '../../domain/entities/category.dart';
import '../../domain/entities/service.dart';
import '../bloc/service_by_category/service_by_category_bloc.dart';

class CategoryPage extends StatefulWidget {
  final Category category;

  const CategoryPage({super.key, required this.category});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  RangeValues priceRange = const RangeValues(0, 3000000);
  RangeValues durationRange = const RangeValues(0, 120);

  @override
  void initState() {
    super.initState();
    // Gọi Bloc fetch service theo category
    context.read<ServiceByCategoryBloc>().add(
      GetServiceByCategoryEvent(widget.category.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: BlocBuilder<ServiceByCategoryBloc, ServiceByCategoryState>(
        builder: (context, state) {
          if (state is ServiceLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ServiceError) {
            return Center(child: Text(state.message));
          } else if (state is ServicesLoaded) {
            final recommended = state.services
                .where((s) => s.isActive)
                .toList();

            final filteredServices = state.services.where((s) {
              return s.price >= priceRange.start &&
                  s.price <= priceRange.end &&
                  s.duration! >= durationRange.start &&
                  s.duration! <= durationRange.end;
            }).toList();
            final PageController controller = PageController(
              viewportFraction: 0.70, // 👈 Hiện 1 item + 0.3 item kế tiếp
            );
            return CustomScrollView(
              slivers: [
                // Recommended
                if (recommended.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Dịch vụ ${widget.category.name}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          PageViewService(
                            controller: controller,
                            services: recommended,
                          ),
                        ],
                      ),
                    ),
                  ),

                // Filter
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Lọc dịch vụ",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Giá: ${priceRange.start.toInt()} - ${priceRange.end.toInt()} VND",
                        ),
                        RangeSlider(
                          values: priceRange,
                          min: 0,
                          max: 3000000,
                          divisions: 10,
                          labels: RangeLabels(
                            priceRange.start.toInt().toString(),
                            priceRange.end.toInt().toString(),
                          ),
                          onChanged: (values) {
                            setState(() => priceRange = values);
                          },
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Thời gian: ${durationRange.start.toInt()} - ${durationRange.end.toInt()} phút",
                        ),
                        RangeSlider(
                          values: durationRange,
                          min: 0,
                          max: 120,
                          divisions: 12,
                          labels: RangeLabels(
                            durationRange.start.toInt().toString(),
                            durationRange.end.toInt().toString(),
                          ),
                          onChanged: (values) {
                            setState(() => durationRange = values);
                          },
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                // Service List
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final service = filteredServices[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _ServiceCard(service: service),
                      );
                    }, childCount: filteredServices.length),
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

// Service Card Widget
class _ServiceCard extends StatelessWidget {
  final Service service;

  const _ServiceCard({required this.service});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/service', arguments: service); //TODO:
      },
      child: Container(
        width: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 1,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.network(
                service.image!,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                service.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                "${service.duration} phút | ${service.price.toInt()} VND",
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
