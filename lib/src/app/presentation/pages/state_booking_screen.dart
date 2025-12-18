import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spa_time_app/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:spa_time_app/src/features/auth/presentation/bloc/auth_state.dart';
import 'package:spa_time_app/src/features/booking/presentation/bloc/booking/booking_bloc.dart';
import 'package:spa_time_app/src/features/booking/presentation/bloc/booking/booking_event.dart';
import 'package:spa_time_app/src/features/booking/presentation/bloc/booking/booking_state.dart';
import '../widgets/upcoming_booking_card.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  void _loadBookings() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<BookingBloc>().add(GetBookingsByUserEvent());
    }
  }

  Future<void> _onRefresh() async {
    _loadBookings();
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Lịch hẹn của tôi",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 4,
      ),
      body: authState is AuthUnauthenticated
          ? _buildLoginPrompt(context)
          : BlocBuilder<BookingBloc, BookingState>(
              builder: (context, state) {
                if (state is BookingLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is BookingError) {
                  //return _buildError(state.message);
                  return _buildEmptyState();
                }

                if (state is GetBookingSuccess) {
                  if (state.bookings.isEmpty) {
                    return _buildEmptyState();
                  }

                  return RefreshIndicator(
                    onRefresh: _onRefresh,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.bookings.length,
                      itemBuilder: (context, index) {
                        final booking = state.bookings[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Stack(
                            children: [
                              UpcomingBookingCard(
                                booking: booking,
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  '/booking-detail',
                                  arguments: booking,
                                ),
                              ),
                              // Positioned(
                              //   right: 16,
                              //   top: 16,
                              //   child: _buildStatusBadge(booking.status),
                              // ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }

                return const SizedBox();
              },
            ),
    );
  }

  Widget _buildLoginPrompt(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline, size: 80),
            const SizedBox(height: 20),
            const Text(
              "Bạn cần đăng nhập để xem lịch hẹn",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
              icon: const Icon(Icons.login),
              label: const Text("Đăng nhập ngay"),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.spa_outlined, size: 80),
            const SizedBox(height: 20),
            const Text(
              "Bạn chưa có lịch hẹn nào.",
              style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Hãy đặt lịch để thư giãn và chăm sóc bản thân ngay hôm nay",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/home'),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text("Đặt lịch ngay"),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildError(String message) {
  //   return Center(
  //     child: Text(
  //       "Lỗi: $message",
  //       style: const TextStyle(color: Colors.redAccent),
  //     ),
  //   );
  // }
}
