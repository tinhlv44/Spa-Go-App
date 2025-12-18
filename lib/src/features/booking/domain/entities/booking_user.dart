// entities/booking_user.dart
class BookingUser {
  final String id;
  final String? fullName;
  final String? email;
  final String? phone;

  BookingUser({required this.id, this.fullName, this.email, this.phone});

  factory BookingUser.fromJson(Map<String, dynamic> json) {
    return BookingUser(
      id: json['_id'] ?? json['id'],
      fullName: json['fullName'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}
