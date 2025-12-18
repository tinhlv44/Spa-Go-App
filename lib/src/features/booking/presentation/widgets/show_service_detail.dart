import 'package:flutter/material.dart';
import 'package:spa_time_app/src/features/booking/presentation/pages/booking_page.dart';
import 'package:spa_time_app/src/features/service/domain/entities/service.dart';
import 'package:spa_time_app/src/features/spa/domain/entities/spa.dart';
import 'package:spa_time_app/theme/app_colors.dart';

import '../../../spa/domain/entities/service.dart';
import '../../../spa/presentation/pages/service_detail.dart';

class ShowServiceSetail {
  static void show(BuildContext context, Service2 service) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // để chiếm nửa màn hình
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6, // 60% màn hình
          minChildSize: 0.4,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 50,
                        height: 5,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(service.images[0]),
                          radius: 28,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            service.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          "${service.rating} (${service.reviewCount} đánh giá)",
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: Colors.redAccent,
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text("Cách bạn ${service.reviewCount} km"),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.access_time, color: Colors.green, size: 20),
                        const SizedBox(width: 4),
                        Text("Thời gian: 60 phút"),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.price_change, color: Colors.blue, size: 20),
                        const SizedBox(width: 4),
                        Text("Giá: 350.000 VNĐ"),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary, // màu nền
                          foregroundColor: Colors.white, // màu chữ
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10), // bo góc
                          ),
                          elevation: 4, // đổ bóng
                        ),
                        onPressed: () {
                          // Navigator.pushNamed(
                          //   context,
                          //   '/booking',
                          //   arguments: {
                          //     "spaName": "Spa Relax",
                          //     "serviceName": "Massage Thư Giãn",
                          //     "price": 250000.0,
                          //     "dateTime": DateTime.now().add(
                          //       const Duration(days: 1),
                          //     ),
                          //   },
                          // );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BookingPage(
                                service: new Service(
                                  id: 'id',
                                  name: 'name',
                                  price: 0,
                                ), // TODO:
                              ),
                            ),
                          );
                        },
                        child: const Text("Đặt lịch ngay"),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // Navigator.pushNamed(
                          //   context,
                          //   '/booking',
                          //   arguments: {
                          //     "spaName": "Spa Relax",
                          //     "serviceName": "Massage Thư Giãn",
                          //     "price": 250000.0,
                          //     "dateTime": DateTime.now().add(
                          //       const Duration(days: 1),
                          //     ),
                          //   },
                          // );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ServiceDetailScreen(
                                service: service,
                                spa: mockSpas
                                    .where((s) => s.id == service.spaId)
                                    .first,
                              ),
                            ),
                          );
                        },
                        child: const Text("Xem chi tiết"),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
