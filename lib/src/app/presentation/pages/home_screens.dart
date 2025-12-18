import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:spa_time_app/src/app/presentation/widgets/category_section.dart';
import 'package:spa_time_app/widgets/button.dart';

import '../../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../../features/auth/presentation/bloc/auth_state.dart';
import '../../../features/service/presentation/widgets/recommended_service_widget.dart';

import '../widgets/customer_review_section.dart';
import '../widgets/promotion_combo_section.dart';
import '../widgets/search_bar.dart';
import '../widgets/slider_section.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _appbar(),
          const SliverToBoxAdapter(child: SizedBox(height: 30)),

          // --- Danh mục ---
          SliverToBoxAdapter(child: CategorySection()),

          // --- Dịch vụ nổi bật ---
          const SliverToBoxAdapter(child: RecommendedServiceWidget()),

          // --- Slider khuyến mãi ---
          SliverToBoxAdapter(child: SliderSection()),

          // --- Combo ưu đãi ---
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              child: PromotionComboSection(),
            ),
          ),

          // --- Lịch hẹn sắp tới ---
          // const SliverToBoxAdapter(child: SizedBox(height: 24)),
          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: const EdgeInsets.symmetric(horizontal: 16),
          //     child: UpcomingBookingCard(),
          //   ),
          // ),

          // --- Đánh giá khách hàng ---
          // const SliverToBoxAdapter(child: SizedBox(height: 24)),
          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: 16),
          //     child: CustomerReviewSection(),
          //   ),
          // ),

          // --- Khoảng trống cuối ---
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }

  SliverAppBar _appbar() {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 120,
      toolbarHeight: 70,
      backgroundColor: Color(0xFF4CAF50),
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final currentHeight = constraints.biggest.height;
          final bool isCollapsed = currentHeight <= (70 + 20);
          final now = DateTime.now();
          final currentDate = DateFormat("'Ngày' dd/MM/y", "vi").format(now);

          return BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              bool isLoggedIn = state is AuthAuthenticated;
              String? username = isLoggedIn ? state.username : null;
              String id = isLoggedIn ? state.userId : '';
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  FlexibleSpaceBar(
                    titlePadding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 8,
                      bottom: 28,
                    ),
                    title: isCollapsed
                        ? Row(
                            children: [
                              if (!isLoggedIn) ...[
                                ButtonBuild(
                                  onTap: () {
                                    Navigator.pushNamed(context, '/login');
                                  },
                                  text: "Đăng nhập",
                                ),
                                const SizedBox(width: 8),
                                ButtonBuild(
                                  onTap: () {
                                    Navigator.pushNamed(context, '/sign-up');
                                  },
                                  text: "Đăng ký",
                                ),
                              ] else ...[
                                Text(
                                  "Xin chào, $username",
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                              const Spacer(),
                              _buildIconButton(
                                Icons.notifications,
                                () => id != ''
                                    ? Navigator.pushNamed(
                                        context,
                                        '/notification',
                                        arguments: id.toString(),
                                      )
                                    : {},
                              ),

                              _buildIconButtonWithMenu(
                                icon: Icons.language,
                                items: const [
                                  PopupMenuItem(
                                    value: "vi",
                                    child: Text("Tiếng Việt"),
                                  ),
                                  PopupMenuItem(
                                    value: "en",
                                    child: Text("English"),
                                  ),
                                ],
                                onSelected: (lang) {
                                  setState(() {
                                    //currentLang = lang;
                                    // lưu vào SharedPreferences hoặc cập nhật Bloc
                                  });
                                },
                              ),
                            ],
                          )
                        : null,
                    background: !isCollapsed
                        ? Container(
                            padding: const EdgeInsets.only(
                              left: 16,
                              right: 16,
                              top: 8,
                              bottom: 28,
                            ),
                            alignment: Alignment.bottomLeft,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      currentDate,
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    if (!isLoggedIn) ...[
                                      Row(
                                        children: [
                                          _buildAuthButton("Đăng nhập", () {
                                            Navigator.pushNamed(
                                              context,
                                              '/login',
                                            );
                                          }),
                                          const SizedBox(width: 8),
                                          _buildAuthButton("Đăng ký", () {
                                            Navigator.pushNamed(
                                              context,
                                              '/sign-up',
                                            );
                                          }),
                                        ],
                                      ),
                                    ] else ...[
                                      Row(
                                        children: [
                                          Text(
                                            "Xin chào, $username",
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          _buildIconButton(
                                            Icons.edit,
                                            () => Navigator.pushNamed(
                                              context,
                                              '/editProfile',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                                const Spacer(),
                                Row(
                                  children: [
                                    _buildIconButton(
                                      Icons.notifications,

                                      () => Navigator.pushNamed(
                                        context,
                                        '/notification',
                                      ),
                                    ),
                                    _buildIconButtonWithMenu(
                                      icon: Icons.language,
                                      items: const [
                                        PopupMenuItem(
                                          value: "vi",
                                          child: Text("Tiếng Việt"),
                                        ),
                                        PopupMenuItem(
                                          value: "en",
                                          child: Text("English"),
                                        ),
                                      ],
                                      onSelected: (lang) {
                                        setState(() {
                                          //currentLang = lang;
                                          // lưu vào SharedPreferences hoặc cập nhật Bloc
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )
                        : null,
                  ),

                  // Search bar nổi
                  SearchBarUI(),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildAuthButton(String text, VoidCallback onTap) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        side: const BorderSide(color: Colors.white54, width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      onPressed: onTap,
      child: Text(text, style: const TextStyle(fontSize: 14)),
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap) {
    return IconButton(
      icon: Icon(icon, color: Colors.white),
      onPressed: onTap,
    );
  }

  Widget _buildIconButtonWithMenu({
    required IconData icon,
    required List<PopupMenuEntry<String>> items,
    required Function(String) onSelected,
  }) {
    return PopupMenuButton<String>(
      icon: Icon(icon, color: Colors.white),
      onSelected: onSelected,
      itemBuilder: (context) => items,
    );
  }
}
