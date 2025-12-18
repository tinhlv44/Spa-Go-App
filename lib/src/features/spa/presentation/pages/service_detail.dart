import 'package:flutter/material.dart';
import 'package:spa_time_app/src/features/spa/presentation/pages/spa_detail.dart';
import 'package:spa_time_app/theme/app_colors.dart';
import '../../domain/entities/service.dart';
import '../../domain/entities/spa.dart';

class ServiceDetailScreen extends StatelessWidget {
  final Service2 service;
  final Spa spa;

  const ServiceDetailScreen({
    super.key,
    required this.service,
    required this.spa,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(service.name),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh chính dịch vụ (Carousel)
            SizedBox(
              height: 200,
              child: PageView(
                children: service.images.isNotEmpty
                    ? service.images
                          .map((img) => Image.network(img, fit: BoxFit.cover))
                          .toList()
                    : [
                        Container(
                          color: Colors.grey[200],
                          child: Icon(Icons.image, size: 50),
                        ),
                      ],
              ),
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
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Spa cung cấp dịch vụ
                  Row(
                    children: [
                      Icon(Icons.spa, size: 20, color: Colors.deepPurple),
                      SizedBox(width: 4),
                      GestureDetector(
                        onTap: () => MaterialPageRoute(
                          builder: (_) => SpaDetailPage(
                            spaId: service.spaId,
                          ), // spa là object Spa
                        ),
                        child: Text(
                          spa.name,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Rating & Reviews
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber[600], size: 18),
                      const SizedBox(width: 4),
                      Text(
                        "${service.rating} (${service.reviewCount} đánh giá)",
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Giá & Thời gian
                  Row(
                    children: [
                      const Icon(Icons.attach_money, size: 20),
                      const SizedBox(width: 4),
                      Text("${service.price} VND"),
                      const SizedBox(width: 16),
                      const Icon(Icons.timer, size: 20),
                      const SizedBox(width: 4),
                      Text("${service.duration} phút"),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Loại & danh mục
                  Text(
                    "Loại: ${service.type}",
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Danh mục: ${service.category}",
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),

                  // Mô tả
                  Text(
                    "Mô tả:",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    service.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),

                  // Nếu là combo
                  if (service.isCombo && service.comboItems.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Combo bao gồm:",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ...service.comboItems.map(
                          (item) => Text(
                            "- $item",
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),

                  // Nút đặt lịch
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigate đến booking page
                        Navigator.pushNamed(
                          context,
                          '/booking',
                          arguments: {'service': service, 'spa': spa},
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        "Đặt lịch ngay",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
