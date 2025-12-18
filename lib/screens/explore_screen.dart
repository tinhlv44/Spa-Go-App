import 'package:flutter/material.dart';
import '../src/features/spa/domain/entities/spa.dart';
import '../widgets/spa_cart.dart';

class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  final List<Map<String, dynamic>> categories = const [
    {"icon": Icons.spa, "label": "Massage"},
    {"icon": Icons.face, "label": "Chăm sóc da"},
    {"icon": Icons.content_cut, "label": "Nail"},
    {"icon": Icons.water_damage, "label": "Tắm trắng"},
    {"icon": Icons.local_florist, "label": "Thư giãn"},
    {"icon": Icons.shower, "label": "Gội đầu"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Sliver app bar nhỏ có search bar
          SliverAppBar(
            pinned: true,
            backgroundColor: Colors.redAccent,
            expandedHeight: 60,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              title: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.centerLeft,
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Text(
                      "Tìm dịch vụ, spa...",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Banner quảng cáo - kéo ngang
          SliverToBoxAdapter(
            child: SizedBox(
              height: 140,
              child: PageView(
                controller: PageController(viewportFraction: 0.85),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        'https://picsum.photos/400/140?blur=2',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        'https://picsum.photos/401/140?blur=3',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Danh mục dịch vụ dạng lưới
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final cat = categories[index];
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.redAccent.withOpacity(0.2),
                      radius: 26,
                      child: Icon(
                        cat['icon'] as IconData,
                        color: Colors.redAccent,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(cat['label'] as String),
                  ],
                );
              }, childCount: categories.length),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1,
              ),
            ),
          ),

          // Danh sách spa nổi bật
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final spa = mockSpas[index];
                return SpaCard(
                  logo: spa.logo,
                  name: spa.name,
                  rating: spa.rating,
                  isDiscount: true,
                  distance: spa.rating,
                  address: spa.address,
                  onTap: () {
                    print("Chọn spa: ${spa.name}");
                  },
                );
              }, childCount: mockSpas.length),
            ),
          ),
        ],
      ),
    );
  }
}
