import 'package:flutter/material.dart';

/// Bảng màu cho app spa chủ đạo xanh lá
class AppColors {
  // 🌿 Màu chủ đạo
  static const Color primary = Color(0xFF4CAF50); // Xanh lá dịu
  static const Color primaryDark = Color(0xFF388E3C); // Xanh lá đậm

  // ✨ Màu phụ / điểm nhấn
  static const Color secondary = Color(0xFF8BC34A); // Xanh ngọc
  static const Color accent = Color(0xFFFFC107); // Vàng nhẹ (highlight)

  // 🎨 Nền & card
  static const Color background = Color(0xFFFAFAF5); // Nền kem nhẹ
  static const Color card = Color(0xFFFFFFFF); // Trắng tinh khiết
  static const Color cardSelect = Color.fromARGB(
    255,
    251,
    255,
    251,
  ); // Trắng tinh khiết

  // 📝 Màu chữ
  static const Color textDark = Color(0xFF333333); // Chữ chính
  static const Color textLight = Colors.white; // Chữ trắng
  static const Color textSecondary = Color(0xFF757575); // Chữ phụ

  // ⚠️ Trạng thái
  static const Color error = Color(0xFFF44336); // Đỏ san hô

  // 🌈 Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF4CAF50), Color(0xFF81C784)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
