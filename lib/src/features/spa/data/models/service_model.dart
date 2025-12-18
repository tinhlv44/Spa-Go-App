import 'package:spa_time_app/src/features/spa/domain/entities/service.dart';

class ServiceModel extends Service2 {
  const ServiceModel({
    required super.id,
    required super.spaId,
    required super.name,
    required super.description,
    required super.price,
    required super.duration,
    required super.type,
    required super.category,
    required super.images,
    required super.isCombo,
    required super.comboItems,
    required super.rating,
    required super.reviewCount,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? '',
      spaId: json['spaId'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
      duration: json['duration'] ?? 0,
      type: json['type'] ?? 'single',
      category: json['category'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      isCombo: json['isCombo'] ?? false,
      comboItems: List<String>.from(json['comboItems'] ?? []),
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "spaId": spaId,
    "name": name,
    "description": description,
    "price": price,
    "duration": duration,
    "type": type,
    "category": category,
    "images": images,
    "isCombo": isCombo,
    "comboItems": comboItems,
    "rating": rating,
    "reviewCount": reviewCount,
  };
}
