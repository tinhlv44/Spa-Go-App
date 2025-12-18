import 'dart:math';

import '../../domain/entities/time_slot.dart';

abstract class BookingSlotRepository {
  Future<List<TimeSlot>> getAvailableSlots(String serviceId, DateTime date);
}

class MockBookingSlotRepository implements BookingSlotRepository {
  @override
  Future<List<TimeSlot>> getAvailableSlots(
    String serviceId,
    DateTime date,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
    return List.generate(10, (index) {
      final hour = 9 + index;
      final random = Random();
      return TimeSlot(
        id: "$hour",
        time: "${hour.toString().padLeft(2, '0')}:00",
        isAvailable: true, // cứ 3 slot sẽ full 1 slot
      );
    });
  }
}
