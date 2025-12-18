import 'package:equatable/equatable.dart';

class BusySlot extends Equatable {
  final String start;
  final String end;

  const BusySlot({required this.start, required this.end});

  @override
  List<Object?> get props => [start, end];
}

class WorkingHours extends Equatable {
  final String start;
  final String end;

  const WorkingHours({required this.start, required this.end});

  @override
  List<Object?> get props => [start, end];
}

class StaffSchedule extends Equatable {
  final String id;
  final String staffId;
  final String date;
  final WorkingHours workingHours;
  final List<BusySlot> busy;

  const StaffSchedule({
    required this.id,
    required this.staffId,
    required this.date,
    required this.workingHours,
    required this.busy,
  });

  @override
  List<Object?> get props => [id, staffId, date, workingHours, busy];
}
