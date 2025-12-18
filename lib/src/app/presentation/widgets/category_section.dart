import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';
import '../../../features/service/domain/entities/category.dart';

class CategorySection extends StatelessWidget {
  CategorySection({super.key});

  final List<Category> spaCategories = [
    Category(id: "massage", name: "Massage", icon: Icons.spa),
    Category(id: "skincare", name: "Chăm sóc da", icon: Icons.face),
    Category(id: "makeup", name: "Trang điểm", icon: Icons.brush),
    Category(id: "haircut", name: "Cắt tóc", icon: Icons.cut),
    Category(id: "nail", name: "Làm móng", icon: Icons.cabin),
    Category(id: "sauna", name: "Xông hơi", icon: Icons.hot_tub),
    Category(id: "relax", name: "Thư giãn", icon: Icons.local_florist),
    Category(id: "therapy", name: "Trị liệu", icon: Icons.health_and_safety),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: spaCategories.map((category) {
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: _buildCategoryItem(context, category),
            );
          }).toList(),
        ),
      ),
    );
  }
}

Widget _buildCategoryItem(BuildContext context, Category category) {
  return InkWell(
    onTap: () {
      Navigator.pushNamed(context, '/category', arguments: category);
    },
    borderRadius: BorderRadius.circular(50),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              shape: BoxShape.circle,
            ),
            child: Icon(category.icon, size: 28, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            category.name,
            style: const TextStyle(fontSize: 8),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
