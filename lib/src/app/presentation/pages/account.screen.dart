import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spa_time_app/theme/app_colors.dart';

import '../../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../../features/auth/presentation/bloc/auth_event.dart';
import '../../../features/auth/presentation/bloc/auth_state.dart';

class AccountTab extends StatelessWidget {
  const AccountTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isLoggedIn = state is AuthAuthenticated;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: Column(
            children: [
              // ================= Header =================
              Container(
                padding: const EdgeInsets.only(
                  top: 60,
                  right: 24,
                  left: 24,
                  bottom: 24,
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: isLoggedIn
                          ? const AssetImage("assets/images/logo.png")
                          : null,
                      backgroundColor: isLoggedIn ? null : AppColors.secondary,
                      child: !isLoggedIn
                          ? const Icon(Icons.person, size: 40)
                          : null,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isLoggedIn ? 'Admin' : "Hãy đăng nhập",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            isLoggedIn ? "Khách hàng" : "Chưa đăng nhập",
                            style: const TextStyle(color: Colors.grey),
                          ),
                          if (!isLoggedIn)
                            Row(
                              children: [
                                ElevatedButton(
                                  onPressed: () =>
                                      Navigator.pushNamed(context, '/login'),
                                  child: const Text("Đăng nhập"),
                                ),
                                const SizedBox(width: 12),
                                ElevatedButton(
                                  onPressed: () =>
                                      Navigator.pushNamed(context, '/sign-up'),
                                  child: const Text("Đăng ký"),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ================= QUICK ACTION NEW UI =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  color: Colors.white,
                  elevation: 0, // không bóng
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _quickItem(Icons.favorite, "Yêu thích", () {
                          Navigator.pushNamed(context, '/favorites');
                        }),
                        _quickItem(Icons.history, "Lịch sử", () {
                          Navigator.pushNamed(context, '/bookingHistory');
                        }),
                        _quickItem(Icons.add_box, "Đặt dịch vụ", () {
                          Navigator.pushNamed(context, '/serviceList');
                        }),
                        _quickItem(Icons.settings, "Cài đặt", () {
                          Navigator.pushNamed(context, '/settings');
                        }),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(children: _buildMenuItems(context, isLoggedIn)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ================= NEW QUICK ACTION ITEM =================
  Widget _quickItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: AppColors.secondary, size: 36),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  // ================= MENU TILE FLAT UI =================
  Widget _menuTile({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Color? color,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Row(
          children: [
            Icon(icon, color: color ?? AppColors.secondary, size: 26),
            const SizedBox(width: 16),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMenuItems(BuildContext context, bool isLoggedIn) {
    final items = <Widget>[];

    void addItem(Widget tile) {
      if (items.isNotEmpty) {
        items.add(
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              height: 0.5,
              thickness: 0.5,
              color: Color(0xFFE0E0E0),
            ),
          ),
        );
      }
      items.add(tile);
    }

    if (isLoggedIn) {
      addItem(
        _menuTile(
          icon: Icons.person,
          text: "Chỉnh sửa thông tin",
          onTap: () => {},
        ),
      );
    }

    addItem(
      _menuTile(
        icon: Icons.favorite,
        text: "Yêu thích",
        onTap: () => {Navigator.pushNamed(context, '/favorites')},
      ),
    );

    addItem(_menuTile(icon: Icons.settings, text: "Cài đặt", onTap: () => {}));

    if (isLoggedIn) {
      addItem(
        _menuTile(
          icon: Icons.logout,
          text: "Đăng xuất",
          color: Colors.red,
          onTap: () => {context.read<AuthBloc>().add(LoggedOut())},
        ),
      );
    }

    return items;
  }
}
