import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spa_time_app/src/features/spa/presentation/bloc/map_event.dart';
import 'package:spa_time_app/src/features/spa/presentation/bloc/map_state.dart';

import '../../domain/usecases/get_near_by_spa_usecase.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final GetNearbySpaUseCase getNearbySpaUseCase;

  MapBloc(this.getNearbySpaUseCase) : super(MapInitial()) {
    on<LoadNearbySpas>((event, emit) async {
      emit(MapLoading());
      try {
        final spas = await getNearbySpaUseCase(event.lat, event.lng);
        emit(MapLoaded(spas: spas));
      } catch (_) {
        emit(MapError("Không thể tải spa gần bạn"));
      }
    });

    on<FilterByCategory>((event, emit) {
      if (state is MapLoaded) {
        final s = state as MapLoaded;
        emit(s.copyWith(selectedCategory: event.categoryId));
      }
    });

    on<SelectSpa>((event, emit) {
      if (state is MapLoaded) {
        final s = state as MapLoaded;
        emit(s.copyWith(selectedSpa: event.spa));
      }
    });
  }
}
