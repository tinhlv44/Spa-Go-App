import '../../domain/entities/staff_schedule.dart';

class StaffScheduleModel extends StaffSchedule {
  const StaffScheduleModel({
    required super.id,
    required super.staffId,
    required super.date,
    required super.workingHours,
    required super.busy,
  });

  factory StaffScheduleModel.fromJson(Map<String, dynamic> json) {
    return StaffScheduleModel(
      id: json['_id'] ?? '',
      staffId: json["staffId"],
      date: json["date"],
      workingHours: WorkingHours(
        start: json["workingHours"]["start"],
        end: json["workingHours"]["end"],
      ),
      busy: (json["busy"] as List<dynamic>? ?? []).map((slot) {
        return BusySlot(start: slot["start"], end: slot["end"]);
      }).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "staffId": staffId,
      "date": date,
      "workingHours": {"start": workingHours.start, "end": workingHours.end},
      "busy": busy
          .map((slot) => {"start": slot.start, "end": slot.end})
          .toList(),
    };
  }

  //   StaffSchedule toEntity() => StaffSchedule(
  //   id: id, staffId: staffId, date: date, workingHours: , busy: [],
  // );
}
