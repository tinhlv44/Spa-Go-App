import 'package:flutter/material.dart';

class ShowSpaDetail {
  static void show(BuildContext context, String spaName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.8, // 80% màn hình
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  // Thanh trên cùng
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(context),
                        ),
                        Expanded(
                          child: Text(
                            spaName,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.map),
                          onPressed: () {
                            // TODO: mở Google Maps hoặc màn hình bản đồ
                          },
                        ),
                      ],
                    ),
                  ),

                  // Ảnh minh hoạ
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      "https://picsum.photos/800/300", // ảnh mock
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Tabs
                  Expanded(
                    child: DefaultTabController(
                      length: 3,
                      child: Column(
                        children: [
                          const TabBar(
                            indicatorColor: Colors.green,
                            labelColor: Colors.green,
                            unselectedLabelColor: Colors.black54,
                            tabs: [
                              Tab(text: "Thông tin"),
                              Tab(text: "Dịch vụ"),
                              Tab(text: "Đánh giá"),
                            ],
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [
                                // Tab 1: Thông tin
                                SingleChildScrollView(
                                  controller: scrollController,
                                  padding: const EdgeInsets.all(16),
                                  child: const Text(
                                    "Spa này chuyên về massage, chăm sóc da và nhiều dịch vụ khác...",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                ),
                                // Tab 2: Dịch vụ
                                ListView(
                                  controller: scrollController,
                                  children: const [
                                    ListTile(
                                      title: Text("Massage toàn thân"),
                                      subtitle: Text("500,000đ / 60 phút"),
                                    ),
                                    ListTile(
                                      title: Text("Chăm sóc da mặt"),
                                      subtitle: Text("300,000đ / 45 phút"),
                                    ),
                                    ListTile(
                                      title: Text("Gội đầu dưỡng sinh"),
                                      subtitle: Text("150,000đ / 30 phút"),
                                    ),
                                  ],
                                ),
                                // Tab 3: Đánh giá
                                ListView(
                                  controller: scrollController,
                                  children: const [
                                    ListTile(
                                      title: Text("Nguyễn Văn A"),
                                      subtitle: Text(
                                        "Rất tuyệt vời, phục vụ chuyên nghiệp!",
                                      ),
                                    ),
                                    ListTile(
                                      title: Text("Trần Thị B"),
                                      subtitle: Text(
                                        "Không gian đẹp, sẽ quay lại.",
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
