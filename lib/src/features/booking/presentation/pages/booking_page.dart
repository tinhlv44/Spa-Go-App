import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:spa_time_app/src/features/booking/domain/entities/time_slot.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../service/domain/entities/service.dart';
import '../../../staff/domain/entities/staff.dart';
import '../../../staff/presentation/bloc/staff/staff_bloc.dart';
import '../../../staff/presentation/bloc/staff/staff_event.dart';
import '../../../staff/presentation/bloc/staff/staff_state.dart';
import '../../data/models/create_booking_request.dart';
import '../../domain/usecases/handle_result.dart';
import '../bloc/booking/booking_bloc.dart';
import '../bloc/booking/booking_event.dart';
import '../bloc/booking/booking_state.dart';
import '../../../../../theme/app_colors.dart';
import '../bloc/booking_slot/booking_slot_bloc.dart';
import '../bloc/payment/payment_bloc.dart';
import '../bloc/payment/payment_event.dart';
import '../bloc/payment/payment_state.dart';

class BookingPage extends StatefulWidget {
  final Service service;
  const BookingPage({super.key, required this.service});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class PaymentMethod {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;

  PaymentMethod({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class _BookingPageState extends State<BookingPage> {
  DateTime selectedDate = DateTime.now();
  TimeSlot? selectedSlot;
  Staff? selectedStaff;
  PaymentMethod? selectedPayment;

  final List<PaymentMethod> paymentMethods = [
    PaymentMethod(
      id: 'cash',
      title: 'Tiền mặt',
      subtitle: 'Thanh toán tại quầy',
      icon: Icons.money,
    ),
    PaymentMethod(
      id: 'momo',
      title: 'MoMo',
      subtitle: 'Ví điện tử QR',
      icon: Icons.account_balance_wallet,
    ),
    PaymentMethod(
      id: 'vnpay',
      title: 'VNPay',
      subtitle: 'Thanh toán QR/VNPAY',
      icon: Icons.qr_code,
    ),
  ];

  @override
  void initState() {
    super.initState();

    // fetch staff dựa theo serviceId
    context.read<StaffBloc>().add(LoadStaffsByServiceId(widget.service.id));

    // fetch slots cho ngày hôm nay
    context.read<BookingSlotBloc>().add(
      FetchAvailableSlotsEvent(
        serviceId: widget.service.id,
        date: selectedDate,
      ),
    );
    // fetch slots for today
    context.read<BookingSlotBloc>().add(
      FetchAvailableSlotsEvent(
        serviceId: widget.service.id,
        date: selectedDate,
      ),
    );

    // default selections
    if (paymentMethods.isNotEmpty) selectedPayment = paymentMethods.first;
  }

  void _onDateChanged(DateTime date) {
    setState(() {
      selectedDate = date;
      selectedSlot = null; // reset selected slot when changing date
    });
    context.read<BookingSlotBloc>().add(
      FetchAvailableSlotsEvent(serviceId: widget.service.id, date: date),
    );
  }

  Future<void> _checkLoginAndProceed() async {
    final authState = context.read<AuthBloc>().state;

    if (authState is! AuthAuthenticated) {
      final result = await Navigator.pushNamed(context, '/login');
      if (result != true) return;
    }

    _onConfirmBooking();
  }

  // void _onConfirmBooking() {
  //   if (selectedSlot == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Vui lòng chọn khung giờ!'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }

  //   final authState = context.read<AuthBloc>().state;
  //   if (authState is! AuthAuthenticated) return;

  //   final userId = authState.userId;

  //   // create booking request - adapt fields as your backend requires
  //   final request = CreateBookingRequest(
  //     userId: userId,
  //     serviceId: widget.service.id,
  //     bookingDate: DateFormat('yyyy-MM-dd').format(selectedDate),
  //     time: selectedSlot!.time,
  //     note: '',
  //     totalPrice: widget.service.price.toDouble(),
  //     paymentMethod: selectedPayment!.id,
  //   );

  //   context.read<BookingBloc>().add(
  //     CreateBookingEvent(bookingRequest: request),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<BookingBloc, BookingState>(
          listener: _onBookingStateChanged,
        ),
        BlocListener<PaymentBloc, PaymentState>(
          listener: _onPaymentStateChanged,
        ),
      ],
      child: _buildUI(context),
    );
  }

  Widget _buildUI(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text('Đặt lịch'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          _buildHeaderCard(),
          const SizedBox(height: 18),
          _buildDateStrip(),
          const SizedBox(height: 16),
          _buildTimeSlots(),
          const SizedBox(height: 16),
          _buildStaffSelector(),
          const SizedBox(height: 16),
          _buildPaymentMethods(),
          const SizedBox(height: 18),
          _buildSummaryCard(),
          const SizedBox(height: 40),
        ],
      ),
      bottomNavigationBar: BlocBuilder<BookingBloc, BookingState>(
        builder: (_, state) => _buildBottomButton(state),
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   final theme = Theme.of(context);
  //   return BlocConsumer<BookingBloc, BookingState>(
  //     listener: (context, state) {
  //       if (state is BookingSuccess) {
  //         if (state.booking.paymentMethod == 'vnpay') {
  //           context.read<PaymentBloc>().add(
  //             CreateVnPayPayment(
  //               bookingId: state.booking.id,
  //               amount: state.booking.totalPrice,
  //             ),
  //           );
  //         } else {
  //           ScaffoldMessenger.of(context).showSnackBar(
  //             const SnackBar(
  //               content: Text('Đặt lịch thành công 🎉'),
  //               backgroundColor: Colors.green,
  //             ),
  //           );
  //           Navigator.pop(context);
  //         }
  //       } else if (state is BookingError) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(content: Text(state.message), backgroundColor: Colors.red),
  //         );
  //       }
  //     },
  //     builder: (context, state) {
  //       return Scaffold(
  //         backgroundColor: Colors.grey.shade50, // soft beige
  //         appBar: AppBar(
  //           backgroundColor: AppColors.primary,
  //           title: const Text('Đặt lịch'),
  //           elevation: 1,
  //         ),
  //         body: ListView(
  //           padding: const EdgeInsets.all(8),
  //           children: [
  //             _buildHeaderCard(),
  //             const SizedBox(height: 18),
  //             Container(
  //               padding: const EdgeInsets.all(14),
  //               decoration: BoxDecoration(
  //                 color: Colors.white,
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   const Text(
  //                     'Chọn ngày',
  //                     style: TextStyle(
  //                       fontSize: 16,
  //                       fontWeight: FontWeight.w600,
  //                     ),
  //                   ),
  //                   const SizedBox(height: 12),
  //                   _buildDateStrip(),
  //                 ],
  //               ),
  //             ),

  //             const SizedBox(height: 16),
  //             Container(
  //               padding: const EdgeInsets.all(14),
  //               decoration: BoxDecoration(
  //                 color: Colors.white,
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   const Text(
  //                     'Chọn khung giờ',
  //                     style: TextStyle(
  //                       fontSize: 16,
  //                       fontWeight: FontWeight.w600,
  //                     ),
  //                   ),
  //                   const SizedBox(height: 12),
  //                   _buildTimeSlots(),
  //                 ],
  //               ),
  //             ),

  //             const SizedBox(height: 16),
  //             Container(
  //               padding: const EdgeInsets.all(14),
  //               decoration: BoxDecoration(
  //                 color: Colors.white,
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   const Text(
  //                     'Chọn nhân viên',
  //                     style: TextStyle(
  //                       fontSize: 16,
  //                       fontWeight: FontWeight.w600,
  //                     ),
  //                   ),
  //                   const SizedBox(height: 12),
  //                   _buildStaffSelector(),
  //                 ],
  //               ),
  //             ),

  //             const SizedBox(height: 16),
  //             Container(
  //               padding: const EdgeInsets.all(14),
  //               decoration: BoxDecoration(
  //                 color: Colors.white,
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   const Text(
  //                     'Phương thức thanh toán',
  //                     style: TextStyle(
  //                       fontSize: 16,
  //                       fontWeight: FontWeight.w600,
  //                     ),
  //                   ),
  //                   const SizedBox(height: 12),
  //                   _buildPaymentMethods(),
  //                 ],
  //               ),
  //             ),

  //             const SizedBox(height: 18),
  //             _buildSummaryCard(),
  //             const SizedBox(height: 40),
  //           ],
  //         ),
  //         bottomNavigationBar:
  //       );
  //     },
  //   );
  // }

  Widget _buildHeaderCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child:
                widget.service.image != null && widget.service.image!.isNotEmpty
                ? Image.network(
                    widget.service.image!,
                    width: 96,
                    height: 96,
                    fit: BoxFit.cover,
                  )
                : Container(width: 96, height: 96, color: Colors.grey[200]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.service.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${widget.service.duration} phút',
                  style: TextStyle(color: Colors.grey[700]),
                ),
                const SizedBox(height: 6),
                Text(
                  NumberFormat.currency(
                    locale: 'vi_VN',
                    symbol: '₫',
                  ).format(widget.service.price),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateStrip() {
    final today = DateTime.now();
    return SizedBox(
      height: 108,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 14,
        itemBuilder: (context, index) {
          final date = today.add(Duration(days: index));
          final isSelected =
              DateFormat('yyyy-MM-dd').format(date) ==
              DateFormat('yyyy-MM-dd').format(selectedDate);
          return GestureDetector(
            onTap: () => _onDateChanged(date),
            child: Container(
              width: 84,
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.cardSelect : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.secondary : Colors.grey,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat.E('vi').format(date),
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    DateFormat('dd').format(date),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown[700],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('MM').format(date),
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTimeSlots() {
    return BlocBuilder<BookingSlotBloc, dynamic>(
      builder: (context, slotState) {
        // slotState expected to contain available slots list; adapt to your real state class
        final List<TimeSlot> slots = [];

        try {
          // attempt to pull from state - adjust according to your BookingSlotState implementation
          if (slotState is dynamic && slotState.slots != null) {
            for (final s in slotState.slots) {
              slots.add(s as TimeSlot);
            }
          }
        } catch (_) {}

        // Fallback demo times when state empty
        if (slots.isEmpty) {
          slots.addAll([
            TimeSlot(time: '09:00', id: '', isAvailable: true),
            TimeSlot(time: '10:00', id: '', isAvailable: true),
            TimeSlot(time: '11:00', id: '', isAvailable: true),
            TimeSlot(time: '13:00', id: '', isAvailable: true),
            TimeSlot(time: '14:00', id: '', isAvailable: true),
            TimeSlot(time: '15:00', id: '', isAvailable: true),
          ]);
        }

        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: slots.map((slot) {
            final isSelected = selectedSlot?.time == slot.time;
            final isDisabled = false; // adapt property
            return GestureDetector(
              onTap: isDisabled
                  ? null
                  : () {
                      setState(() => selectedSlot = slot);
                    },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isDisabled
                      ? Colors.grey[200]
                      : isSelected
                      ? AppColors.cardSelect
                      : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.secondary
                        : Colors.grey.shade300,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      slot.time,
                      style: TextStyle(
                        color: isDisabled ? Colors.grey : Colors.brown[800],
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    if (isDisabled) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.lock, size: 14, color: Colors.grey),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildStaffSelector() {
    return BlocBuilder<StaffBloc, StaffState>(
      builder: (context, state) {
        if (state is StaffLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is StaffError) {
          return Center(child: Text(state.message));
        } else if (state is StaffLoaded) {
          final staffListFromBloc = state.staffs;

          if (staffListFromBloc.isEmpty) {
            return const Center(
              child: Text('Không có nhân viên cho dịch vụ này'),
            );
          }

          selectedStaff ??= staffListFromBloc.first;

          return SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: staffListFromBloc.length,
              itemBuilder: (context, index) {
                final s = staffListFromBloc[index];
                final isSelected = selectedStaff?.id == s.id;

                return GestureDetector(
                  onTap: () => setState(() => selectedStaff = s),
                  child: Container(
                    width: 140,
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.cardSelect : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.secondary
                            : Colors.grey.shade200,
                      ),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: (s.avatar != '')
                              ? NetworkImage(s.avatar!)
                              : NetworkImage(
                                  'https://th.bing.com/th/id/OIP.4Q7-yMnrlnqwR4ORH7c06AHaHa?w=169&h=180&c=7&r=0&o=7&dpr=1.1&pid=1.7&rm=3',
                                ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          s.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          s.position ?? 'Nhân viên',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[700],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildPaymentMethods() {
    return Column(
      children: paymentMethods.map((p) {
        final isSelected = selectedPayment?.id == p.id;
        return GestureDetector(
          onTap: () => setState(() => selectedPayment = p),
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.cardSelect : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.secondary : Colors.grey.shade200,
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.grey[100],
                  child: Icon(p.icon, color: Colors.brown[700]),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        p.subtitle,
                        style: TextStyle(color: Colors.grey[700], fontSize: 12),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  Icon(Icons.check_circle, color: AppColors.primary),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tóm tắt',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const Divider(height: 18),
          _summaryRow('Dịch vụ', widget.service.name),
          _summaryRow('Ngày', DateFormat('dd/MM/yyyy').format(selectedDate)),
          _summaryRow('Giờ', selectedSlot?.time ?? '-'),
          _summaryRow('Nhân viên', selectedStaff?.name ?? '-'),
          _summaryRow('Thanh toán', selectedPayment?.title ?? '-'),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tổng',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              Text(
                NumberFormat.currency(
                  locale: 'vi_VN',
                  symbol: '₫',
                ).format(widget.service.price),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: Colors.grey[700])),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton(BookingState state) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        height: 58,
        child: ElevatedButton(
          onPressed: state is BookingLoading ? null : _checkLoginAndProceed,
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(AppColors.primary),
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          child: state is BookingLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text(
                  'Xác nhận đặt lịch',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
        ),
      ),
    );
  }

  void _onBookingStateChanged(BuildContext context, BookingState state) {
    // if (state is BookingLoading) {
    //   _showLoading();
    // }

    if (state is BookingSuccess) {
      _hideLoading();

      if (state.booking.paymentMethod == 'vnpay') {
        context.read<PaymentBloc>().add(
          CreateVnPayPayment(
            bookingId: state.booking.id,
            amount: state.booking.totalPrice,
          ),
        );
      } else {
        _showSuccess('Đặt lịch thành công 🎉');
        Navigator.pop(context);
      }
    }

    if (state is BookingError) {
      _hideLoading();
      _showError(state.message);
    }
  }

  Future<void> _onPaymentStateChanged(
    BuildContext context,
    PaymentState state,
  ) async {
    if (state is PaymentLoading) {
      _showLoading();
    }
    if (state is PaymentUrlReady) {
      _hideLoading();
      await launchUrl(
        Uri.parse(state.paymentUrl),
        mode: LaunchMode.externalApplication,
      );
      // context.read<PaymentBloc>().add(
      //   VnPayResultReceived(success: true, bookingId: 'k'),
      // );
    }
    if (state is PaymentSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Thanh toán thành công 🎉'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.popUntil(context, (route) => route.isFirst);
    }

    if (state is PaymentFailure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Thanh toán thất bại (${state.errorCode})'),
          backgroundColor: Colors.red,
        ),
      );
    }
    // if (state is PaymentSuccess) {
    //   _hideLoading();
    //   _showSuccess('Thanh toán thành công 🎉');
    //   Navigator.popUntil(context, (route) => route.isFirst);
    // }

    // if (state is PaymentFailure) {
    //   _hideLoading();
    //   _showError(state.message);
    // }
  }

  void _onConfirmBooking() {
    if (selectedSlot == null || selectedStaff == null) {
      _showError('Vui lòng chọn đầy đủ thông tin');
      return;
    }

    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) return;

    context.read<BookingBloc>().add(
      CreateBookingEvent(
        bookingRequest: CreateBookingRequest(
          userId: authState.userId,
          serviceId: widget.service.id,
          //staffId: selectedStaff!.id,
          bookingDate: DateFormat('yyyy-MM-dd').format(selectedDate),
          time: selectedSlot!.time,
          totalPrice: widget.service.price.toDouble(),
          paymentMethod: selectedPayment!.id,
        ),
      ),
    );
  }

  void _showLoading() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
  }

  void _hideLoading() {
    // if (Navigator.canPop(context)) Navigator.pop(context);
  }

  void _showSuccess(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }
}
