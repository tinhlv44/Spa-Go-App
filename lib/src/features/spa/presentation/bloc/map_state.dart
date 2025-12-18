import '../../domain/entities/spa.dart';

abstract class MapState {}

class MapInitial extends MapState {}

class MapLoading extends MapState {}

class MapLoaded extends MapState {
  final List<Spa> spas;
  final String? selectedCategory;
  final Spa? selectedSpa;

  MapLoaded({required this.spas, this.selectedCategory, this.selectedSpa});

  MapLoaded copyWith({
    List<Spa>? spas,
    String? selectedCategory,
    Spa? selectedSpa,
  }) {
    return MapLoaded(
      spas: spas ?? this.spas,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedSpa: selectedSpa,
    );
  }
}

class MapError extends MapState {
  final String message;
  MapError(this.message);
}
