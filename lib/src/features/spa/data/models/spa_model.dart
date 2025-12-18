import 'package:spa_time_app/src/features/spa/domain/entities/spa.dart';

class SpaModel extends Spa {
  const SpaModel({
    required super.id,
    required super.name,
    required super.description,
    required super.address,
    required super.location,
    required super.openHours,
    required super.logo,
    required super.images,
    required super.rating,
    required super.reviewCount,
    required super.ownerId,
    required super.serviceIds,
  });

  factory SpaModel.fromJson(Map<String, dynamic> json) {
    return SpaModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      address: json['address'] ?? '',
      location: Location.fromJson(json['location'] ?? {}),
      openHours: Map<String, String>.from(json['openHours'] ?? {}),
      logo: json['logo'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      ownerId: json['ownerId'] ?? '',
      serviceIds: List<String>.from(json['serviceIds'] ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "address": address,
    "location": location,
    "openHours": openHours,
    "logo": logo,
    "images": images,
    "rating": rating,
    "reviewCount": reviewCount,
    "ownerId": ownerId,
    "serviceIds": serviceIds,
  };
}
