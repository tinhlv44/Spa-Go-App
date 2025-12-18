import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:spa_time_app/src/features/booking/data/models/booking_model.dart';
import 'package:spa_time_app/src/features/booking/domain/entities/booking_service.dart';
import 'package:spa_time_app/src/features/booking/domain/entities/booking_user.dart';
import 'package:spa_time_app/src/features/rating/presentation/pages/view_rv_page.dart';
import '../../../rating/presentation/pages/review_page.dart';
import '../bloc/booking/booking_bloc.dart';
import '../bloc/booking/booking_event.dart';
import '../bloc/booking/booking_state.dart';

class BookingDetailPage extends StatelessWidget {
  final BookingModel booking;

  const BookingDetailPage({super.key, required this.booking});

  // ------------------------
  // STATUS UI HELPERS
  // ------------------------
  Color _statusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orangeAccent;
      case 'confirmed':
        return Colors.blueAccent;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.redAccent;
      default:
        return Colors.grey;
    }
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'pending':
        return 'Đang chờ xác nhận';
      case 'confirmed':
        return 'Đã xác nhận';
      case 'completed':
        return 'Hoàn thành';
      case 'cancelled':
        return 'Đã hủy';
      default:
        return 'Không xác định';
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateTime = DateFormat(
      'HH:mm, dd/MM/yyyy',
    ).format(DateTime.parse('${booking.bookingDate} ${booking.time}'));

    final user = booking.user as BookingUser;
    final serviceMap = booking.service;

    final String serviceName = serviceMap is Map ? "${serviceMap['name']}" : "";
    final String? serviceImage = serviceMap is Map
        ? serviceMap["image"] as String?
        : null;

    BuildContext? dialogContext;

    return BlocListener<BookingBloc, BookingState>(
      listener: (context, state) {
        if (state is CancelBookingLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (ctx) {
              dialogContext = ctx;
              return const Center(child: CircularProgressIndicator());
            },
          );
        }

        if (state is CancelBookingSuccess) {
          if (dialogContext != null) Navigator.pop(dialogContext!);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Hủy lịch thành công!"),
              backgroundColor: Colors.redAccent,
            ),
          );
          context.read<BookingBloc>().add(GetBookingsByUserEvent());

          Navigator.pop(context, true);
        }

        if (state is BookingError) {
          if (dialogContext != null) Navigator.pop(dialogContext!);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },

      child: Scaffold(
        appBar: AppBar(
          title: const Text("Chi tiết lịch hẹn"),
          centerTitle: true,
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IMAGE
              if (serviceImage != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    serviceImage,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 180,
                      color: Colors.grey[200],
                      child: const Icon(Icons.image_not_supported, size: 60),
                    ),
                  ),
                ),

              const SizedBox(height: 16),

              // SERVICE NAME
              Text(
                serviceName.isEmpty ? "Dịch vụ" : serviceName,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // STATUS BADGE
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: _statusColor(booking.status).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.info,
                      size: 18,
                      color: _statusColor(booking.status),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _statusLabel(booking.status),
                      style: TextStyle(
                        color: _statusColor(booking.status),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              _infoTile(Icons.calendar_today, "Thời gian", dateTime),
              const Divider(height: 24),

              _infoTile(
                Icons.person,
                "Khách hàng",
                user.fullName ?? user.email ?? "Ẩn danh",
              ),
              const Divider(height: 24),

              _infoTile(
                Icons.payment,
                "Thanh toán",
                "${booking.paymentMethod.toUpperCase()} - ${booking.paymentStatus.toUpperCase()}",
              ),
              const Divider(height: 24),

              _infoTile(
                Icons.attach_money,
                "Tổng tiền",
                "${booking.totalPrice.toStringAsFixed(0)} VND",
              ),

              if (booking.note != null && booking.note!.isNotEmpty) ...[
                const Divider(height: 24),
                _infoTile(Icons.note, "Ghi chú", booking.note!),
              ],

              const SizedBox(height: 32),

              // ACTION BUTTONS
              if (booking.status == 'pending') _cancelButton(context),

              if (booking.status == 'completed') _ratingButton(context),
            ],
          ),
        ),
      ),
    );
  }

  // ------------------------
  // UI SECTION WIDGETS
  // ------------------------

  Widget _cancelButton(BuildContext context) {
    return Center(
      child: ElevatedButton.icon(
        onPressed: () async {
          final confirm = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text("Xác nhận hủy lịch"),
              content: const Text(
                "Bạn có chắc chắn muốn hủy lịch hẹn này không?",
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text("Không"),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text(
                    "Hủy lịch",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          );

          if (confirm == true) {
            context.read<BookingBloc>().add(
              CancelBookingEvent(bookingId: booking.id),
            );
          }
        },
        icon: const Icon(Icons.cancel_outlined),
        label: const Text(
          "Hủy lịch hẹn",
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }

  Widget _ratingButton(BuildContext context) {
    return Center(
      child: ElevatedButton.icon(
        onPressed: () {
          booking.isRated
              ? Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ViewReviewPage(bookingId: booking.id),
                  ),
                )
              : Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ReviewPage(
                      bookingId: booking.id,
                      serviceId: (booking.service as BookingService).id,
                    ),
                  ),
                );
        },
        icon: const Icon(Icons.rate_review_outlined),
        label: Text(
          booking.isRated ? 'Xem lại đánh giá' : "Đánh giá dịch vụ",
          style: const TextStyle(fontSize: 16),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: Colors.grey.shade700),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
              ),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(fontSize: 15)),
            ],
          ),
        ),
      ],
    );
  }
}
