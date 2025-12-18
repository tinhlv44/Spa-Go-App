import '../entities/spa.dart';
import '../repositories/spa_repository.dart';

class GetNearbySpaUseCase {
  final SpaRepository repository;
  GetNearbySpaUseCase(this.repository);

  Future<List<Spa>> call(double lat, double lng) {
    return repository.getNearbySpas(lat, lng);
  }
}
