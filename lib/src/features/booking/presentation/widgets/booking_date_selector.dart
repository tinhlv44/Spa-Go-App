import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../theme/app_colors.dart';
import '../../domain/entities/time_slot.dart';
import '../bloc/booking_slot/booking_slot_bloc.dart';

class BookingSlotSelector extends StatelessWidget {
  final String serviceId;
  final DateTime selectedDate;
  final TimeSlot? selectedSlot;
  final Function(TimeSlot) onSelect;

  const BookingSlotSelector({
    super.key,
    required this.serviceId,
    required this.selectedDate,
    required this.onSelect,
    this.selectedSlot,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingSlotBloc, BookingSlotState>(
      builder: (context, state) {
        if (state is BookingSlotLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is BookingSlotLoaded) {
          final availableSlots = state.slots;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: availableSlots.map((slot) {
              final isSelected = selectedSlot?.id == slot.id;
              return GestureDetector(
                onTap: slot.isAvailable ? () => onSelect(slot) : null,
                child: Container(
                  width: 90,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: !slot.isAvailable
                        ? Colors.grey[300]
                        : isSelected
                        ? AppColors.primary
                        : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : Colors.grey.shade400,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    slot.time,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: slot.isAvailable
                          ? (isSelected ? Colors.white : Colors.black87)
                          : Colors.grey,
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        } else if (state is BookingSlotError) {
          return Center(child: Text(state.message));
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
