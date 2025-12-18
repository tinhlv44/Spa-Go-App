import '../../domain/entities/service.dart';

class ServiceModel extends Service {
  const ServiceModel({
    required super.id,
    required super.name,
    required super.price,
    super.description,
    super.shortDescription,
    super.thumbnailUrl,
    super.duration,
    super.category,
    super.image,
    super.banner,
    super.images,
    super.isActive,
    super.discount,
    super.finalPrice,
    super.ratingAverage,
    super.ratingCount,
    super.bookCount,
    super.tags,
    super.steps,
    super.sessions,
    super.embedding,
  });

  /// Tạo từ JSON
  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'],
      shortDescription: json['shortDescription'],
      thumbnailUrl: json['thumbnailUrl'],
      duration: json['duration'],
      category: json['category'],
      image: json['image'],
      banner: json['banner'],
      images: (json['images'] is List)
          ? (json['images'] as List).map((e) => e.toString()).toList()
          : [],
      isActive: json['isActive'] ?? true,
      discount: (json['discount'] ?? 0).toDouble(),
      finalPrice: (json['finalPrice'] ?? 0).toDouble(),
      ratingAverage: (json['ratingAverage'] ?? 0).toDouble(),
      ratingCount: json['ratingCount'] ?? 0,
      bookCount: json['bookCount'] ?? 0,
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList(),
      steps: (json['steps'] is List)
          ? (json['steps'] as List).map((e) {
              if (e is Map<String, dynamic>) {
                return StepItem(
                  id: e['id'] ?? '',
                  title: e['title'] ?? '',
                  description: e['description'] ?? '',
                );
              } else {
                return StepItem(id: '', title: e.toString(), description: '');
              }
            }).toList()
          : [],
      sessions: (json['sessions'] is List)
          ? (json['sessions'] as List).map((e) {
              if (e is Map<String, dynamic>) {
                return SessionItem(
                  name: e['name'] ?? '',
                  price: e['price'] ?? '',
                  duration: e['duration'] ?? '',
                );
              } else {
                return SessionItem(name: e.toString(), price: '', duration: '');
              }
            }).toList()
          : [],
      embedding: (json['embedding'] as List?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
    );
  }

  /// Chuyển về JSON
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'price': price,
      'description': description,
      'shortDescription': shortDescription,
      'thumbnailUrl': thumbnailUrl,
      'duration': duration,
      'category': category,
      'image': image,
      'banner': banner,
      'images': images,
      'isActive': isActive,
      'discount': discount,
      'finalPrice': finalPrice,
      'ratingAverage': ratingAverage,
      'ratingCount': ratingCount,
      'bookCount': bookCount,
      'tags': tags,
      'steps': steps
          ?.map(
            (e) => {'id': e.id, 'title': e.title, 'description': e.description},
          )
          .toList(),
      'sessions': sessions
          ?.map(
            (e) => {'name': e.name, 'price': e.price, 'duration': e.duration},
          )
          .toList(),
      'embedding': embedding,
    };
  }

  /// Chuyển từ Entity
  factory ServiceModel.fromEntity(Service entity) {
    return ServiceModel(
      id: entity.id,
      name: entity.name,
      price: entity.price,
      description: entity.description,
      shortDescription: entity.shortDescription,
      thumbnailUrl: entity.thumbnailUrl,
      duration: entity.duration,
      category: entity.category,
      image: entity.image,
      banner: entity.banner,
      images: entity.images,
      isActive: entity.isActive,
      discount: entity.discount,
      finalPrice: entity.finalPrice,
      ratingAverage: entity.ratingAverage,
      ratingCount: entity.ratingCount,
      bookCount: entity.bookCount,
      tags: entity.tags,
      steps: entity.steps,
      sessions: entity.sessions,
      embedding: entity.embedding,
    );
  }

  /// Chuyển về Entity
  Service toEntity() {
    return Service(
      id: id,
      name: name,
      price: price,
      description: description,
      shortDescription: shortDescription,
      thumbnailUrl: thumbnailUrl,
      duration: duration,
      category: category,
      image: image,
      banner: banner,
      images: images,
      isActive: isActive,
      discount: discount,
      finalPrice: finalPrice,
      ratingAverage: ratingAverage,
      ratingCount: ratingCount,
      bookCount: bookCount,
      tags: tags,
      steps: steps,
      sessions: sessions,
      embedding: embedding,
    );
  }
}
