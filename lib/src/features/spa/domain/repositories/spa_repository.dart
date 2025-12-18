import '../entities/spa.dart';

abstract class SpaRepository {
  Future<List<Spa>> getNearbySpas(double lat, double lng);
  Future<List<Spa>> searchSpa(String query);
}
