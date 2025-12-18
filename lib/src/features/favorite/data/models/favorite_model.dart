import '../../../service/data/models/service_model.dart';
import '../../domain/entities/favorite.dart';

class FavoriteModel extends Favorite {
  FavoriteModel({
    required super.id,
    required super.service,
    required super.createdAt,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    final serviceJson = json['service'];
    final serviceModel = (serviceJson is Map<String, dynamic>)
        ? ServiceModel(
            id: serviceJson['_id'] ?? '',
            name: serviceJson['name'] ?? '',
            price: (serviceJson['price'] ?? 0).toDouble(),
            image: serviceJson['image'] ?? '',
          )
        : ServiceModel(id: '', name: '', price: 0);

    return FavoriteModel(
      id: json['_id'] ?? '',
      service: serviceModel,
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }
}
