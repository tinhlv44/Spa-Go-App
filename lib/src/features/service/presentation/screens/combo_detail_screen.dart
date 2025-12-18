import 'package:flutter/material.dart';

class ComboModel {
  final String id;
  final String title;
  final String imageUrl;
  final int originalPrice;
  final int discountPrice;
  final String description;
  final List<String> sessions; // lộ trình từng buổi
  final List<String> benefits; // lợi ích combo

  ComboModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.originalPrice,
    required this.discountPrice,
    required this.description,
    required this.sessions,
    required this.benefits,
  });
}

class ComboDetailScreen extends StatelessWidget {
  final ComboModel combo;

  const ComboDetailScreen({super.key, required this.combo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(combo.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner ảnh
            Image.network(combo.imageUrl, height: 220, fit: BoxFit.cover),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    combo.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Giá gốc: ${combo.originalPrice}đ",
                    style: const TextStyle(
                      decoration: TextDecoration.lineThrough,
                      color: Colors.grey,
                    ),
                  ),

                  Text(
                    "Giá ưu đãi: ${combo.discountPrice}đ",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    "Nội dung combo",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),

                  Text(combo.description),

                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text("Đặt ngay"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
