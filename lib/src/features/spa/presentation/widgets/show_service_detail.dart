import 'package:flutter/material.dart';

import '../../domain/entities/spa.dart';

class ShowServiceSetail {
  static void show(BuildContext context, Spa spa) {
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
                          backgroundImage: NetworkImage(spa.logo),
                          radius: 28,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            spa.name,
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
                        Text("${spa.rating} (${spa.reviewCount} đánh giá)"),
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
                        Text("Cách bạn ${spa.rating} km"),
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
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            '/booking',
                            arguments: {
                              "spaName": "Spa Relax",
                              "serviceName": "Massage Thư Giãn",
                              "price": 250000.0,
                              "dateTime": DateTime.now().add(
                                const Duration(days: 1),
                              ),
                            },
                          );
                        },
                        child: const Text("Đặt lịch ngaay"),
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
