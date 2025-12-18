import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
// import 'package:spa_time_app/models/spa_model2.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../features/spa/domain/entities/spa.dart';

// Giả sử bạn đặt class Spa và mockSpas như trên

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;

  final LatLng _defaultCenter = const LatLng(
    11.0465,
    106.6800,
  ); // Trung tâm Bình Dương

  Position? _currentPosition;
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _determinePosition().then((_) {
      _loadSpaMarkers();
      if (_currentPosition != null) {
        mapController.animateCamera(
          CameraUpdate.newLatLngZoom(
            LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
            14,
          ),
        );
      }
    });
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Bạn có thể hiện dialog nhắc bật GPS
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return;
    }

    final position = await Geolocator.getCurrentPosition();
    setState(() {
      _currentPosition = position;
    });
  }

  void _loadSpaMarkers() {
    _markers = mockSpas.map((spa) {
      return Marker(
        markerId: MarkerId(spa.name),
        position: LatLng(spa.location.lat, spa.location.lng),
        onTap: () {
          _showSpaDetailsBottomSheet(spa);
        },
      );
    }).toSet();
    setState(() {});
  }

  void _showSpaDetailsBottomSheet(Spa spa) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                spa.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text("Đánh giá: ${spa.rating} ⭐"),
              const SizedBox(height: 4),
              Text("Khoảng cách: ${spa.rating.toStringAsFixed(1)} km"), //fdfdf
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _openGoogleMapsDirections(spa.location.lat, spa.location.lng);
                },
                icon: const Icon(Icons.directions),
                label: const Text("Chỉ đường"),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  Future<void> _openGoogleMapsDirections(double lat, double lng) async {
    String url = '';
    if (_currentPosition != null) {
      url =
          'https://www.google.com/maps/dir/?api=1&origin=${_currentPosition!.latitude},${_currentPosition!.longitude}&destination=$lat,$lng&travelmode=driving';
    } else {
      url = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
    }

    if (await canLaunchUrl(url as Uri)) {
      await launchUrl(url as Uri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không thể mở ứng dụng bản đồ')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final initialCameraPosition = _currentPosition != null
        ? CameraPosition(
            target: LatLng(
              _currentPosition!.latitude,
              _currentPosition!.longitude,
            ),
            zoom: 14,
          )
        : CameraPosition(target: _defaultCenter, zoom: 14);

    return Scaffold(
      appBar: AppBar(title: const Text("Bản đồ Spa Bình Dương")),
      body: GoogleMap(
        onMapCreated: _onMapCreated,
        initialCameraPosition: initialCameraPosition,
        myLocationEnabled: true,
        markers: _markers,
        myLocationButtonEnabled: true,
      ),
    );
  }
}
