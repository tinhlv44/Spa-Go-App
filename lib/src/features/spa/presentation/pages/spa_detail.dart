import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:spa_time_app/src/features/service/domain/entities/service.dart';
import 'package:spa_time_app/src/features/spa/domain/entities/service.dart';
import 'package:spa_time_app/theme/app_colors.dart';

import '../../../../../util/local.dart';
import '../../../booking/presentation/pages/booking_page.dart';
import '../../domain/entities/spa.dart';
import '../bloc/spa/spa_bloc.dart';

class SpaDetailPage extends StatefulWidget {
  final String spaId;
  const SpaDetailPage({super.key, required this.spaId});

  @override
  State<SpaDetailPage> createState() => _SpaDetailPageState();
}

class _SpaDetailPageState extends State<SpaDetailPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SpaDetailBloc()..add(LoadSpaDetail(widget.spaId)),
      child: BlocBuilder<SpaDetailBloc, SpaDetailState>(
        builder: (context, state) {
          if (state is SpaDetailLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (state is SpaDetailError) {
            return Scaffold(body: Center(child: Text(state.message)));
          }
          if (state is SpaDetailLoaded) {
            final spa = state.spa;
            final services = state.services;

            return Scaffold(
              body: CustomScrollView(
                physics: ClampingScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    expandedHeight: 120,
                    pinned: true,
                    title: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: CircleIcon(icon: Icons.arrow_back, size: 32),
                        ),
                        Spacer(),
                        CircleIcon(icon: Icons.favorite_outline, size: 32),
                      ],
                    ),
                    automaticallyImplyLeading: false,
                    backgroundColor: Colors.white,
                    iconTheme: const IconThemeData(color: Colors.black),
                    flexibleSpace: LayoutBuilder(
                      builder: (context, constraints) {
                        final currentHeight = constraints.biggest.height;
                        final bool isCollapsed = currentHeight <= 110;
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            FlexibleSpaceBar(
                              centerTitle: false,
                              titlePadding: const EdgeInsets.only(
                                left: 56,
                                bottom: 16,
                              ),
                              title: isCollapsed
                                  ? Padding(
                                      padding: const EdgeInsets.only(
                                        left: 16.0,
                                      ),
                                      child: Text(
                                        spa.name,
                                        style: const TextStyle(
                                          color: Colors.black,
                                        ),
                                      ),
                                    )
                                  : null,
                              background: Container(
                                color: AppColors.primary,
                                padding: EdgeInsets.only(top: 80),
                              ),
                            ),
                            if (!isCollapsed) _buildIntro(spa),
                          ],
                        );
                      },
                    ),
                  ),

                  // Info Spa
                  SliverToBoxAdapter(child: SizedBox(height: 80)),
                  // Giới thiệu quán
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Giới thiệu",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(spa.description),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 120,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: spa.images.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      spa.images[index],
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Container(
                                        width: 120,
                                        height: 120,
                                        color: Colors.grey[200],
                                        child: const Icon(
                                          Icons.image_not_supported,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Tiêu đề + Filter
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Danh mục dịch vụ",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          PopupMenuButton<String>(
                            icon: const Icon(Icons.filter_list),
                            onSelected: (value) {
                              // TODO: xử lý filter theo giá/thời gian
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: "price",
                                child: Text("Sắp xếp theo giá"),
                              ),
                              const PopupMenuItem(
                                value: "duration",
                                child: Text("Sắp xếp theo thời lượng"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Lưới dịch vụ
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final service = services[index];
                        return _serviceGridCard(service, context);
                      }, childCount: services.length),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.8,
                          ),
                    ),
                  ),

                  // Đánh giá
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Đánh giá",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: 3,
                            separatorBuilder: (_, __) => const Divider(),
                            itemBuilder: (context, index) {
                              return ListTile(
                                leading: const CircleAvatar(
                                  child: Icon(Icons.person),
                                ),
                                title: Text("Khách hàng ${index + 1}"),
                                subtitle: const Text(
                                  "Dịch vụ tốt, nhân viên nhiệt tình.",
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: List.generate(
                                    5,
                                    (star) => const Icon(
                                      Icons.star,
                                      size: 16,
                                      color: Colors.amber,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }

  // Widget con cho 1 card dịch vụ
  Widget _serviceGridCard(Service2 service, BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ảnh minh họa
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.network(
              service.images[0],
              height: 80,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      service.price.toString(),
                      style: const TextStyle(fontSize: 13, color: Colors.green),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.timer, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      service.duration.toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookingPage(
                          service: new Service(
                            id: 'id',
                            name: 'name',
                            price: 0,
                          ), //service, // TODO: ..
                        ),
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "Đặt ngay",
                      style: TextStyle(fontSize: 13, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Positioned _buildIntro(Spa spa) {
    return Positioned(
      bottom: -100,
      left: 16,
      right: 16,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          width: 320,
          height: 160,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black)],
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo bên trái
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  spa.logo,
                  height: 96,
                  width: 96,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              // Nội dung bên phải
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Tên spa
                    Text(
                      spa.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    // Rating + khoảng cách
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          spa.rating.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 14),
                        ),
                        const SizedBox(width: 8),
                        const Text("•", style: TextStyle(fontSize: 14)),
                        const SizedBox(width: 8),
                        Icon(
                          Icons.location_on,
                          color: Colors.grey[600],
                          size: 16,
                        ),
                        const SizedBox(width: 4),

                        FutureBuilder(
                          builder: (context, snapshot) {
                            if (!snapshot.hasData)
                              return const CircularProgressIndicator();

                            final userPosition = snapshot.data!;
                            final distanceInKm =
                                Geolocator.distanceBetween(
                                  userPosition.latitude,
                                  userPosition.longitude,
                                  spa.location.lat,
                                  spa.location.lng,
                                ) /
                                1000;

                            return Text(
                              '${distanceInKm.toStringAsFixed(1)} km',
                              style: const TextStyle(fontSize: 14),
                            );
                          },
                          future: LocationService.getCurrentLocation(),
                        ),
                      ],
                    ),
                    Text('8:00-00:00', style: TextStyle(color: Colors.red)),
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

class CircleIcon extends StatelessWidget {
  final IconData icon;
  final double size;

  const CircleIcon({super.key, required this.icon, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size + 16,
      height: size + 16,
      decoration: const BoxDecoration(
        color: Colors.grey,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: size, color: Colors.white),
    );
  }
}
