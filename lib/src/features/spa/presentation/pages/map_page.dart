import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:spa_time_app/src/features/spa/presentation/pages/spa_detail.dart';
import '../../../../../injection_container.dart';
import '../../../../../util/local.dart';
import '../../domain/entities/spa.dart';
import '../bloc/button_show_sheet.dart';
import '../bloc/map_bloc.dart';
import '../bloc/map_event.dart';
import '../bloc/map_state.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  double? userLat;
  double? userLng;
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();

  @override
  void initState() {
    super.initState();
    _loadLocation();
  }

  Future<void> _loadLocation() async {
    try {
      final position = await LocationService.getCurrentLocation();
      setState(() {
        userLat = position.latitude;
        userLng = position.longitude;
      });
    } catch (e) {
      print("Lỗi lấy vị trí: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    if (userLat == null || userLng == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return BlocProvider(
      create: (_) => sl<MapBloc>()..add(LoadNearbySpas(userLat!, userLng!)),
      child: Scaffold(
        body: BlocBuilder<MapBloc, MapState>(
          builder: (context, state) {
            if (state is MapLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is MapLoaded) {
              // final filteredSpas =
              //     state.selectedCategory == null ||
              //         state.selectedCategory == "all"
              //     ? state.spas
              //     : state.spas
              //           .where(
              //             (spa) => spa.categoryId == state.selectedCategory,
              //           )
              //           .toList();

              return LayoutBuilder(
                builder: (context, constraints) {
                  final screenHeight = constraints.maxHeight;

                  return SafeArea(
                    child: Stack(
                      children: [
                        // Google Map dưới cùng
                        GGoogleMap(
                          userLat: userLat,
                          userLng: userLng,
                          //filteredSpas: filteredSpas,
                          filteredSpas: mockSpas,
                        ),

                        // Search bar
                        Positioned(
                          top: 40,
                          left: 16,
                          right: 16,
                          child: _buildSearchBar(),
                        ),

                        // Category filter
                        Positioned(
                          top: 100,
                          left: 0,
                          right: 0,
                          height: 50,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _buildCategoryChip(context, "all", "Tất cả"),
                              _buildCategoryChip(context, "massage", "Massage"),
                              _buildCategoryChip(context, "facial", "Facial"),
                              _buildCategoryChip(context, "nail", "Nail"),
                              _buildCategoryChip(context, "hair", "Hair"),
                            ],
                          ),
                        ),

                        // Chi tiết spa khi chọn marker
                        if (state.selectedSpa != null)
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: _buildSpaDetailSheet(
                              context,
                              state.selectedSpa!,
                              userLat!,
                              userLng!,
                            ),
                          ),

                        // Bottom sheet draggable
                        // NotificationListener<DraggableScrollableNotification>(
                        //   onNotification: (notification) {
                        //     context.read<SheetCubit>().updateExtent(
                        //       notification.extent,
                        //     );
                        //     return true;
                        //   },
                        //   child: DraggableScrollableSheet(
                        //     controller: _sheetController,
                        //     initialChildSize: 0.6,
                        //     minChildSize: 0.0,
                        //     maxChildSize: 0.8,
                        //     builder: (context, scrollController) {
                        //       return Container(
                        //         decoration: const BoxDecoration(
                        //           color: Colors.white,
                        //           borderRadius: BorderRadius.vertical(
                        //             top: Radius.circular(16),
                        //           ),
                        //           boxShadow: [
                        //             BoxShadow(
                        //               color: Colors.black26,
                        //               blurRadius: 5,
                        //             ),
                        //           ],
                        //         ),
                        //         child: Column(
                        //           children: [
                        //             // Thanh tiêu đề + nút X
                        //             Padding(
                        //               padding: const EdgeInsets.symmetric(
                        //                 horizontal: 16,
                        //                 vertical: 12,
                        //               ),
                        //               child: Row(
                        //                 mainAxisAlignment:
                        //                     MainAxisAlignment.spaceBetween,
                        //                 children: [
                        //                   const Text(
                        //                     "Tên Spa",
                        //                     style: TextStyle(
                        //                       fontSize: 18,
                        //                       fontWeight: FontWeight.bold,
                        //                     ),
                        //                   ),
                        //                   IconButton(
                        //                     icon: const Icon(Icons.close),
                        //                     onPressed: () {
                        //                       _sheetController.animateTo(
                        //                         0.0,
                        //                         duration: const Duration(
                        //                           milliseconds: 300,
                        //                         ),
                        //                         curve: Curves.easeIn,
                        //                       );
                        //                     },
                        //                   ),
                        //                 ],
                        //               ),
                        //             ),
                        //             Flexible(
                        //               child: DefaultTabController(
                        //                 length: 5, // số tab
                        //                 child: Column(
                        //                   children: [
                        //                     // TabBar scroll ngang
                        //                     TabBar(
                        //                       isScrollable: true,
                        //                       tabAlignment: TabAlignment.start,
                        //                       indicatorColor: AppColors.primary,
                        //                       labelColor: Colors.black,
                        //                       tabs: const [
                        //                         Tab(text: "Thông tin"),
                        //                         Tab(text: "Dịch vụ"),
                        //                         Tab(text: "Đánh giá"),
                        //                         Tab(text: "Hình ảnh"),
                        //                         Tab(text: "Quy định"),
                        //                       ],
                        //                     ),

                        //                     // Nội dung tab
                        //                     Flexible(
                        //                       child: TabBarView(
                        //                         children: [
                        //                           // Thông tin
                        //                           ListView(
                        //                             controller: scrollController,
                        //                             padding: const EdgeInsets.all(
                        //                               16,
                        //                             ),
                        //                             children: const [
                        //                               Text("Giới thiệu Spa..."),
                        //                               SizedBox(height: 20),
                        //                               Text("Địa chỉ: ..."),
                        //                               Text("Hotline: ..."),
                        //                             ],
                        //                           ),

                        //                           // Dịch vụ
                        //                           ListView(
                        //                             controller: scrollController,
                        //                             padding: const EdgeInsets.all(
                        //                               16,
                        //                             ),
                        //                             children: const [
                        //                               ListTile(
                        //                                 title: Text(
                        //                                   "Massage toàn thân",
                        //                                 ),
                        //                                 subtitle: Text("60 phút"),
                        //                                 trailing: Text(
                        //                                   "500,000₫",
                        //                                 ),
                        //                               ),
                        //                               ListTile(
                        //                                 title: Text(
                        //                                   "Facial cơ bản",
                        //                                 ),
                        //                                 subtitle: Text("45 phút"),
                        //                                 trailing: Text(
                        //                                   "300,000₫",
                        //                                 ),
                        //                               ),
                        //                             ],
                        //                           ),

                        //                           // Đánh giá
                        //                           ListView(
                        //                             controller: scrollController,
                        //                             padding: const EdgeInsets.all(
                        //                               16,
                        //                             ),
                        //                             children: const [
                        //                               ListTile(
                        //                                 leading: Icon(
                        //                                   Icons.person,
                        //                                 ),
                        //                                 title: Text(
                        //                                   "Nguyễn Văn A",
                        //                                 ),
                        //                                 subtitle: Text(
                        //                                   "Rất hài lòng, 5 sao",
                        //                                 ),
                        //                               ),
                        //                               ListTile(
                        //                                 leading: Icon(
                        //                                   Icons.person,
                        //                                 ),
                        //                                 title: Text("Trần Thị B"),
                        //                                 subtitle: Text(
                        //                                   "Dịch vụ tốt nhưng chờ hơi lâu",
                        //                                 ),
                        //                               ),
                        //                             ],
                        //                           ),

                        //                           // Hình ảnh
                        //                           GridView.count(
                        //                             physics:
                        //                                 const NeverScrollableScrollPhysics(),
                        //                             controller: scrollController,
                        //                             crossAxisCount: 2,
                        //                             padding: const EdgeInsets.all(
                        //                               8,
                        //                             ),
                        //                             children: List.generate(
                        //                               6,
                        //                               (i) => Container(
                        //                                 margin:
                        //                                     const EdgeInsets.all(
                        //                                       8,
                        //                                     ),
                        //                                 color: Colors.grey[300],
                        //                                 child: const Icon(
                        //                                   Icons.image,
                        //                                   size: 50,
                        //                                 ),
                        //                               ),
                        //                             ),
                        //                           ),

                        //                           // Quy định
                        //                           ListView(
                        //                             controller: scrollController,
                        //                             padding: const EdgeInsets.all(
                        //                               16,
                        //                             ),
                        //                             children: const [
                        //                               Text(
                        //                                 "- Vui lòng đặt lịch trước khi đến.",
                        //                               ),
                        //                               Text(
                        //                                 "- Không hoàn tiền sau khi đã sử dụng dịch vụ.",
                        //                               ),
                        //                               Text("- Tuân thủ giờ hẹn."),
                        //                             ],
                        //                           ),
                        //                         ],
                        //                       ),
                        //                     ),
                        //                   ],
                        //                 ),
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       );
                        //     },
                        //   ),
                        // ),

                        // FAB di chuyển theo sheet
                        BlocBuilder<SheetCubit, double>(
                          builder: (context, extent) {
                            final sheetHeight = extent * screenHeight;

                            return AnimatedPositioned(
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeOut,
                              bottom: sheetHeight + 20,
                              right: 20,
                              child: FloatingActionButton(
                                onPressed: () {
                                  if (extent == 0.0) {
                                    _sheetController.animateTo(
                                      0.2,
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      curve: Curves.easeOut,
                                    );
                                  } else {
                                    _sheetController.animateTo(
                                      0.0,
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      curve: Curves.easeIn,
                                    );
                                  }
                                },
                                child: Icon(
                                  extent == 0.0
                                      ? Icons.arrow_upward
                                      : Icons.close,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            } else if (state is MapError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 8),
          Text("Tìm kiếm địa điểm...", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context, String id, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: ChoiceChip(
        label: Text(label),
        selected:
            context.read<MapBloc>().state is MapLoaded &&
            (context.read<MapBloc>().state as MapLoaded).selectedCategory == id,
        onSelected: (_) {
          context.read<MapBloc>().add(FilterByCategory(id));
        },
      ),
    );
  }

  Widget _buildSpaDetailSheet(
    BuildContext context,
    Spa spa,
    double userLat,
    double userLng,
  ) {
    final distance = _calculateDistance(
      userLat,
      userLng,
      spa.location.lat,
      spa.location.lng,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            spa.name,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(spa.address),
          Text("Khoảng cách: ${distance.toStringAsFixed(2)} km"),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber),
              Text(spa.rating.toStringAsFixed(1)),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SpaDetailPage(spaId: spa.id),
              ),
            ),
            child: Text('Xem chi tiết', style: TextStyle(color: Colors.blue)),
          ),
          // ...spa.services.map(
          //   (s) => ListTile(
          //     title: Text(s.name),
          //     subtitle: Text("Giờ: ${s.availableSlots.join(", ")}"),
          //     trailing: Text("${s.price}₫"),
          //   ),
          // ),
        ],
      ),
    );
  }

  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const R = 6371; // km
    final dLat = (lat2 - lat1) * (pi / 180);
    final dLon = (lon2 - lon1) * (pi / 180);
    final a =
        (sin(dLat / 2) * sin(dLat / 2)) +
        cos(lat1 * (pi / 180)) *
            cos(lat2 * (pi / 180)) *
            (sin(dLon / 2) * sin(dLon / 2));
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }
}

class GGoogleMap extends StatelessWidget {
  const GGoogleMap({
    super.key,
    required this.userLat,
    required this.userLng,
    required this.filteredSpas,
  });

  final double? userLat;
  final double? userLng;
  final List<Spa> filteredSpas;

  @override
  Widget build(BuildContext context) {
    print(userLat);
    print(userLng);
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: LatLng(userLat!, userLng!),
        zoom: 14,
      ),
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      markers: {
        // Marker vị trí user
        Marker(
          markerId: const MarkerId("myLocation"),
          position: LatLng(userLat!, userLng!),
          infoWindow: const InfoWindow(title: "Vị trí của tôi"),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueAzure,
          ),
        ),
        // Các spa
        ...filteredSpas.map(
          (spa) => Marker(
            markerId: MarkerId(spa.id),
            position: LatLng(spa.location.lat, spa.location.lng),
            infoWindow: InfoWindow(title: spa.name),
            onTap: () {
              context.read<MapBloc>().add(SelectSpa(spa));
            },
          ),
        ),
      },
    );
  }
}
