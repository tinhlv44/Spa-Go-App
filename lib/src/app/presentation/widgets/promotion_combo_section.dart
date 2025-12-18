import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:spa_time_app/src/features/service/domain/entities/service.dart';

import '../../../features/service/presentation/screens/combo_detail_screen.dart';

class PromotionComboSection extends StatelessWidget {
  // final List<Map<String, dynamic>> combos = [
  //   {
  //     'title': 'Combo Thư Giãn Toàn Thân',
  //     'desc': 'Massage + Xông hơi + Chăm sóc da',
  //     'price': 499000,
  //     'image': 'https://bongspa.vn/wp-content/uploads/2023/03/massage-6.png',
  //   },
  //   {
  //     'title': 'Combo Nâng Cơ Da Mặt',
  //     'desc': 'Facial + Chăm sóc chuyên sâu',
  //     'price': 599000,
  //     'image': 'https://bongspa.vn/wp-content/uploads/2023/03/massage-6.png',
  //   },
  // ];
  final ComboModel combos = ComboModel(
    id: "combo_01",
    title: "Combo Massage Thư Giãn 3 Buổi",
    imageUrl: "https://bongspa.vn/wp-content/uploads/2023/03/massage-6.png",
    originalPrice: 1500000,
    discountPrice: 900000,
    description:
        "Combo massage phục hồi năng lượng gồm 3 buổi, giúp thư giãn cơ thể, "
        "giảm đau mỏi và cải thiện giấc ngủ. Phù hợp cho người làm việc nhiều, "
        "stress hoặc vận động mạnh.",
    sessions: [
      "Buổi 1: Massage body Thụy Điển 60 phút – giảm căng cơ toàn thân.",
      "Buổi 2: Massage đá nóng 70 phút – khai thông khí huyết, thư giãn sâu.",
      "Buổi 3: Massage tinh dầu 60 phút – phục hồi và cân bằng năng lượng.",
    ],
    benefits: [
      "Giảm stress, thư giãn tinh thần",
      "Giảm đau cổ vai gáy",
      "Cải thiện tuần hoàn máu",
      "Ngủ ngon và sâu giấc hơn",
    ],
  );

  PromotionComboSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Combo ưu đãi hot",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 1,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final combo = combos;
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/service',
                    arguments: Service(
                      id: "68eeb3cab1adfb61b322b769",
                      name: "Massage Body Thư Giãn",
                      price: 450000,
                      description:
                          """Massage Body Thư Giãn là liệu pháp massage toàn thân giúp:
- Giảm căng cơ và mệt mỏi sau một ngày dài làm việc.
- Cải thiện tuần hoàn máu và lưu thông năng lượng cơ thể.
- Giảm stress, căng thẳng tinh thần và giúp bạn ngủ ngon hơn.
- Mang lại cảm giác thư giãn sâu, nhẹ nhàng và tràn đầy năng lượng.
Phương pháp sử dụng các kỹ thuật massage nhẹ nhàng đến vừa phải, kết hợp với tinh dầu thiên nhiên, giúp thư giãn cơ bắp, tăng cường sức khỏe và cân bằng cơ thể.""",
                      shortDescription:
                          "Massage thư giãn toàn thân với tinh dầu thiên nhiên",
                      thumbnailUrl:
                          "https://tse4.mm.bing.net/th/id/OIP.bxA6ynosJG_Jc2H2kXI3JQHaHa?rs=1&pid=ImgDetMain&o=7&rm=3",
                      duration: 60,
                      category: "massage",
                      image:
                          "https://sattva.com.vn/wp-content/uploads/2022/09/298921696_151240130849736_3249767289457208772_n.jpg",
                      banner:
                          "https://sattva.com.vn/wp-content/uploads/2022/09/298921696_151240130849736_3249767289457208772_n.jpg",
                      images: [
                        "https://sattva.com.vn/wp-content/uploads/2022/09/298921696_151240130849736_3249767289457208772_n.jpg",
                        "https://tse1.mm.bing.net/th/id/OIP.8VvK3ssvewdAME-ohs-4ugHaEW?rs=1&pid=ImgDetMain&o=7&rm=3",
                      ],
                      isActive: true,
                      discount: 10,
                      finalPrice: 405000,
                      ratingAverage: 5,
                      ratingCount: 2,
                      bookCount: 0,
                      tags: ["thư giãn", "toàn thân", "căng thẳng"],
                      steps: [
                        StepItem(
                          id: "step1",
                          title: "Khởi động cơ thể",
                          description:
                              "Massage nhẹ nhàng các cơ chính để chuẩn bị cơ thể.",
                        ),
                        StepItem(
                          id: "step2",
                          title: "Massage tinh dầu",
                          description:
                              "Sử dụng tinh dầu thiên nhiên để massage toàn thân.",
                        ),
                      ],
                      sessions: [
                        SessionItem(
                          name: "Buổi 1",
                          price: "450000",
                          duration: "60 phút",
                        ),
                        SessionItem(
                          name: "Buổi 2",
                          price: "450000",
                          duration: "60 phút",
                        ),
                      ],
                    ),
                  );
                },
                child: Container(
                  width: 260,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: NetworkImage(combo.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    alignment: Alignment.bottomLeft,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          combo.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          combo.description,
                          style: const TextStyle(color: Colors.white70),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          NumberFormat.currency(
                            locale: 'vi_VN',
                            symbol: '₫',
                          ).format(combo.discountPrice),
                          style: const TextStyle(
                            color: Colors.pinkAccent,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
