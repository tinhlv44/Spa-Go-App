import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:spa_time_app/src/core/usecase/usecase.dart';
import '../../../domain/entities/favorite.dart';
import '../../../domain/usecases/add_favorite.dart';
import '../../../domain/usecases/get_favorites.dart';
import '../../../domain/usecases/remove_favorite.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final GetFavoritesUseCase getFavoritesUseCase;
  final AddFavoriteUseCase addFavoriteUseCase;
  final RemoveFavoriteUseCase removeFavoriteUseCase;

  FavoriteBloc({
    required this.getFavoritesUseCase,
    required this.addFavoriteUseCase,
    required this.removeFavoriteUseCase,
  }) : super(FavoriteInitial()) {
    on<LoadFavoritesEvent>(_onLoadFavorites);
    on<AddFavoriteEvent>(_onAddFavorite);
    on<RemoveFavoriteEvent>(_onRemoveFavorite);
  }

  // Load danh sách yêu thích
  Future<void> _onLoadFavorites(
    LoadFavoritesEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(FavoriteLoading());
    final result = await getFavoritesUseCase(NoParams());
    result.fold(
      (failure) => emit(FavoriteError(failure.message)),
      (favorites) => emit(FavoriteLoaded(favorites)),
    );
  }

  // Thêm yêu thích
  Future<void> _onAddFavorite(
    AddFavoriteEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(FavoriteLoading());
    final result = await addFavoriteUseCase(
      AddFavoriteParams(serviceId: event.serviceId),
    );

    result.fold((failure) => emit(FavoriteError(failure.message)), (_) {
      // Nếu thêm thành công, load lại danh sách
      add(LoadFavoritesEvent());
    });
  }

  // Xóa yêu thích
  Future<void> _onRemoveFavorite(
    RemoveFavoriteEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(FavoriteLoading());
    final result = await removeFavoriteUseCase(
      RemoveFavoriteParams(serviceId: event.serviceId),
    );

    result.fold((failure) => emit(FavoriteError(failure.message)), (_) {
      // Nếu xoá thành công, load lại danh sách
      add(LoadFavoritesEvent());
    });
  }
}
