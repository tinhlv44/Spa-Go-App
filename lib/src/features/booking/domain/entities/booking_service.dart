// entities/booking_service.dart
class BookingService {
  final String id;
  final String? name;
  final double? price;
  final int? duration;
  final String? image;

  BookingService({
    required this.id,
    this.name,
    this.price,
    this.duration,
    this.image,
  });

  factory BookingService.fromJson(Map<String, dynamic> json) {
    return BookingService(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
      duration: json['duration'],
      image: json['thumbnailUrl'] ?? '',
    );
  }
}
