import 'package:equatable/equatable.dart';

class Service extends Equatable {
  final String id;
  final String name;
  final double price;
  final String? description;
  final String? shortDescription;
  final String? thumbnailUrl;
  final int? duration; // phút
  final String? category;
  final String? image;
  final String? banner;
  final List<String>? images;
  final bool isActive;
  final double discount;
  final double? finalPrice;
  final double? ratingAverage;
  final int ratingCount;
  final int bookCount;
  final List<String>? tags;

  // ✅ Mới
  final List<StepItem>? steps; // các bước quy trình
  final List<SessionItem>? sessions; // các buổi lộ trình
  final List<double>? embedding; // AI embedding vector

  const Service({
    required this.id,
    required this.name,
    required this.price,
    this.description,
    this.shortDescription,
    this.thumbnailUrl,
    this.duration,
    this.category,
    this.image,
    this.banner,
    this.images,
    this.isActive = true,
    this.discount = 0,
    this.finalPrice,
    this.ratingAverage = 0,
    this.ratingCount = 0,
    this.bookCount = 0,
    this.tags,
    this.steps,
    this.sessions,
    this.embedding,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    price,
    description,
    shortDescription,
    thumbnailUrl,
    duration,
    category,
    image,
    banner,
    images,
    isActive,
    discount,
    finalPrice,
    ratingAverage,
    ratingCount,
    bookCount,
    tags,
    steps,
    sessions,
    embedding,
  ];

  Service copyWith({
    String? id,
    String? name,
    double? price,
    String? description,
    String? shortDescription,
    String? thumbnailUrl,
    int? duration,
    String? category,
    String? image,
    String? banner,
    List<String>? images,
    bool? isActive,
    double? discount,
    double? finalPrice,
    double? ratingAverage,
    int? ratingCount,
    int? bookCount,
    List<String>? tags,
    List<StepItem>? steps,
    List<SessionItem>? sessions,
    List<double>? embedding,
  }) {
    return Service(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      description: description ?? this.description,
      shortDescription: shortDescription ?? this.shortDescription,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      duration: duration ?? this.duration,
      category: category ?? this.category,
      image: image ?? this.image,
      banner: banner ?? this.banner,
      images: images ?? this.images,
      isActive: isActive ?? this.isActive,
      discount: discount ?? this.discount,
      finalPrice: finalPrice ?? this.finalPrice,
      ratingAverage: ratingAverage ?? this.ratingAverage,
      ratingCount: ratingCount ?? this.ratingCount,
      bookCount: bookCount ?? this.bookCount,
      tags: tags ?? this.tags,
      steps: steps ?? this.steps,
      sessions: sessions ?? this.sessions,
      embedding: embedding ?? this.embedding,
    );
  }

  @override
  String toString() {
    return 'Service(id: $id, name: $name, price: $price, discount: $discount, rating: $ratingAverage)';
  }
}

class StepItem extends Equatable {
  final String id;
  final String title;
  final String description;

  const StepItem({
    required this.id,
    required this.title,
    required this.description,
  });

  @override
  List<Object?> get props => [id, title, description];
}

class SessionItem extends Equatable {
  final String name;
  final String price;
  final String duration;

  const SessionItem({
    required this.name,
    required this.price,
    required this.duration,
  });

  @override
  List<Object?> get props => [name, price, duration];
}
