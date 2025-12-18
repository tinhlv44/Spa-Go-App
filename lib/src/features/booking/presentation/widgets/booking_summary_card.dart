import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../theme/app_colors.dart';

class BookingSummaryCard extends StatelessWidget {
  final double price;
  final int duration;

  const BookingSummaryCard({
    super.key,
    required this.price,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tóm tắt dịch vụ',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 12),
          _buildRow('Thời lượng', '$duration phút'),
          const SizedBox(height: 4),
          _buildRow('Giá', currency.format(price), highlight: true),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool highlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54)),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            color: highlight ? AppColors.primary : Colors.black,
            fontWeight: highlight ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
