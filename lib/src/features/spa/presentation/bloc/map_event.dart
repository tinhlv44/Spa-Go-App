import '../../domain/entities/spa.dart';

abstract class MapEvent {}

class LoadNearbySpas extends MapEvent {
  final double lat;
  final double lng;
  LoadNearbySpas(this.lat, this.lng);
}

class FilterByCategory extends MapEvent {
  final String categoryId;
  FilterByCategory(this.categoryId);
}

class SelectSpa extends MapEvent {
  final Spa spa;
  SelectSpa(this.spa);
}
