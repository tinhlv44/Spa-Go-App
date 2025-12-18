import 'package:geolocator/geolocator.dart';

class LocationService {
  /// Yêu cầu quyền & lấy vị trí hiện tại
  static Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Kiểm tra GPS đã bật chưa
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('GPS chưa bật');
    }

    // Kiểm tra quyền
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Người dùng từ chối cấp quyền');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Người dùng từ chối vĩnh viễn');
    }

    // Lấy vị trí hiện tại
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
