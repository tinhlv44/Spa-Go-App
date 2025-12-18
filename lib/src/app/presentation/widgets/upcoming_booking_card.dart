import 'package:flutter/material.dart';
import 'package:spa_time_app/src/features/booking/data/models/booking_model.dart';
import 'package:intl/intl.dart';
import 'package:spa_time_app/src/features/booking/domain/entities/booking_service.dart';

class UpcomingBookingCard extends StatelessWidget {
  final BookingModel booking;
  final VoidCallback? onTap;

  const UpcomingBookingCard({super.key, required this.booking, this.onTap});

  Color _statusColor(String status) {
    switch (status) {
      case 'pending': // pending
        return Colors.orange;
      case 'confirmed': // confirmed
        return Colors.blue;
      case 'completed': // completed
        return Colors.green;
      case 'cancelled': // cancelled
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _statusText(String status) {
    switch (status) {
      case 'pending':
        return "Chờ xác nhận";
      case 'confirmed':
        return "Đã xác nhận";
      case 'completed':
        return "Đã hoàn thành";
      case 'cancelled':
        return "Đã hủy";
      default:
        return "Không xác định";
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateTime = DateFormat(
      'HH:mm, dd/MM/yyyy',
    ).format(DateTime.parse('${booking.bookingDate} ${booking.time}'));

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child:
                    (booking.service as BookingService).image != null &&
                        (booking.service as BookingService).image!.isNotEmpty
                    ? Image.network(
                        (booking.service as BookingService).image!,
                        fit: BoxFit.cover,
                      )
                    : const Icon(Icons.spa, color: Colors.white, size: 30),
              ),
            ),

            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (booking.service as BookingService).name!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(dateTime, style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 2),
                  // Text(
                  //   (booking.user as BookingUser).fullName ??
                  //       'Không có', // hoặc địa điểm/chi nhánh
                  //   style: const TextStyle(color: Colors.black45, fontSize: 13),
                  // ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusColor(booking.status),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _statusText(booking.status),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: onTap,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
