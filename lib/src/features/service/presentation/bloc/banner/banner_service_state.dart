// presentation/bloc/banner_service_state.dart
part of 'banner_service_bloc.dart';

abstract class BannerServiceState extends Equatable {
  const BannerServiceState();

  @override
  List<Object?> get props => [];
}

class BannerServiceInitial extends BannerServiceState {}

class BannerServiceLoading extends BannerServiceState {}

class BannerServiceLoaded extends BannerServiceState {
  final List<Service> services;

  const BannerServiceLoaded(this.services);

  @override
  List<Object?> get props => [services];
}

class BannerServiceError extends BannerServiceState {
  final String message;

  const BannerServiceError(this.message);

  @override
  List<Object?> get props => [message];
}
