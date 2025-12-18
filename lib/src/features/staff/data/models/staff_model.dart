import '../../domain/entities/staff.dart';

class StaffModel extends Staff {
  const StaffModel({
    required super.id,
    required super.name,
    super.phone,
    super.avatar,
    super.position,
    required super.serviceIds,
    required super.isActive,
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) {
    return StaffModel(
      id: json['_id'] ?? '',
      name: json['name'],
      phone: json['phone'],
      avatar: json['avatar'],
      position: json['position'],
      serviceIds: List<String>.from(json['serviceIds'] ?? []),
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "phone": phone,
    "avatar": avatar,
    "position": position,
    "serviceIds": serviceIds,
    "isActive": isActive,
  };

  Staff toEntity() => Staff(
    id: id,
    name: name,
    phone: phone,
    avatar: avatar,
    position: position,
    serviceIds: serviceIds,
    isActive: isActive,
  );
}
