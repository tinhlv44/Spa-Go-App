part of 'favorite_bloc.dart';

abstract class FavoriteEvent extends Equatable {
  const FavoriteEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavoritesEvent extends FavoriteEvent {
  const LoadFavoritesEvent();

  @override
  List<Object?> get props => [];
}

class AddFavoriteEvent extends FavoriteEvent {
  final String serviceId;

  const AddFavoriteEvent({required this.serviceId});

  @override
  List<Object?> get props => [serviceId];
}

class RemoveFavoriteEvent extends FavoriteEvent {
  final String serviceId;

  const RemoveFavoriteEvent({required this.serviceId});

  @override
  List<Object?> get props => [serviceId];
}
