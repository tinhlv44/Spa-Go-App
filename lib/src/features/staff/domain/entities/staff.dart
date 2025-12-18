import 'package:equatable/equatable.dart';

class Staff extends Equatable {
  final String id;
  final String name;
  final String? phone;
  final String? avatar;
  final String? position;
  final List<String> serviceIds;
  final bool isActive;

  const Staff({
    required this.id,
    required this.name,
    this.phone,
    this.avatar,
    this.position,
    required this.serviceIds,
    required this.isActive,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    phone,
    avatar,
    position,
    serviceIds,
    isActive,
  ];
}
