import 'package:flutter/material.dart';

class BookingTimeSelector extends StatelessWidget {
  final TimeOfDay? selectedTime;
  final ValueChanged<TimeOfDay> onTimeSelected;

  const BookingTimeSelector({
    super.key,
    required this.selectedTime,
    required this.onTimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Text(
        selectedTime == null
            ? 'Chọn giờ'
            : 'Giờ: ${selectedTime!.format(context)}',
      ),
      trailing: const Icon(Icons.access_time, color: Colors.pinkAccent),
      onTap: () async {
        final picked = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
        );
        if (picked != null) onTimeSelected(picked);
      },
    );
  }
}
