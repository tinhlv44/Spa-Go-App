import '../../../service/domain/entities/service.dart';

class Favorite {
  final String id;
  final Service service;
  final DateTime createdAt;

  Favorite({required this.id, required this.service, required this.createdAt});
}
