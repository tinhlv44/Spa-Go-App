import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String fullName;
  final bool isActive;
  final String phone;
  final String? address;
  final String role;
  final String? avatar;
  final String gender;
  final DateTime dateOfBirth;

  const User({
    required this.id,
    required this.email,
    required this.fullName,
    required this.isActive,
    required this.phone,
    this.address,
    required this.role,
    required this.gender,
    required this.dateOfBirth,
    this.avatar,
  });

  /// ⚙️ copyWith giúp bạn tạo bản sao với thay đổi 1 vài field
  User copyWith({
    String? id,
    String? email,
    String? fullName,
    bool? isActive,
    String? phone,
    String? address,
    String? role,
    String? avatar,
    String? gender,
    DateTime? dateOfBirth,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      isActive: isActive ?? this.isActive,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    );
  }

  /// ⚖️ Equatable giúp so sánh đối tượng dễ dàng (thường dùng với Bloc, Riverpod, v.v.)
  @override
  List<Object?> get props => [
    id,
    email,
    fullName,
    isActive,
    phone,
    address,
    role,
    avatar,
    gender,
    dateOfBirth,
  ];

  @override
  String toString() {
    return 'User(id: $id, email: $email, fullName: $fullName, role: $role)';
  }
}
