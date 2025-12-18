import 'package:flutter/material.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  // Hàm chọn ngày
  Future<void> _pickDate() async {
    DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // Hàm chọn giờ
  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Đặt lịch"),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Chọn ngày
            ListTile(
              title: Text(
                selectedDate == null
                    ? "Chọn ngày"
                    : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
              ),
              trailing: const Icon(Icons.calendar_today, color: Colors.pink),
              onTap: _pickDate,
            ),

            const SizedBox(height: 16),

            // Chọn giờ
            ListTile(
              title: Text(
                selectedTime == null
                    ? "Chọn giờ"
                    : "${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}",
              ),
              trailing: const Icon(Icons.access_time, color: Colors.pink),
              onTap: _pickTime,
            ),

            const SizedBox(height: 24),

            // Nút xác nhận
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  if (selectedDate != null && selectedTime != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Đặt lịch thành công: ${selectedDate!.day}/${selectedDate!.month} lúc ${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}",
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Vui lòng chọn ngày và giờ")),
                    );
                  }
                },
                child: const Text("Xác nhận"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
