import '../../domain/entities/service.dart';
import '../../domain/entities/spa.dart';
import '../../domain/repositories/spa_repository.dart';

class SpaRepositoryImpl implements SpaRepository {
  @override
  Future<List<Spa>> getNearbySpas(double lat, double lng) async {
    await Future.delayed(const Duration(seconds: 1));

    final categories = ["massage", "facial", "nail", "hair"];

    return List.generate(10, (i) {
      final category = categories[i % categories.length];

      final services = [
        Service2(
          id: "s1",
          name: "Gói ${category.toUpperCase()} cơ bản",
          price: 200000 + i * 10000,
          spaId: '',
          description: 'hehe',
          duration: 8,
          type: '',
          category: '',
          images: [],
          isCombo: false,
          comboItems: [],
          rating: 4,
          reviewCount: 5,
        ),
        Service2(
          id: "s2",
          name: "Gói ${category.toUpperCase()} VIP",
          price: 400000 + i * 20000,
          spaId: '',
          description: '',
          duration: 6,
          type: '',
          category: '',
          images: [],
          isCombo: true,
          comboItems: ['s1'],
          rating: 4,
          reviewCount: 5,
        ),
      ];

      return Spa(
        id: "spa$i",
        name: "Spa ${i + 1}",
        address: "Địa chỉ spa ${i + 1}",
        rating: 3.5 + (i % 5) * 0.3,
        description: '',
        location: Location(lat: lat + (i * 0.001), lng: lng + (i * 0.001)),
        openHours: {},
        logo: 'assets/images/logo/png',
        images: ['assets/images/logo/png'],
        reviewCount: 200,
        ownerId: '',
        serviceIds: [],
      );
    });
  }

  @override
  Future<List<Spa>> searchSpa(String query) {
    // TODO: implement searchSpa
    throw UnimplementedError();
  }
}
