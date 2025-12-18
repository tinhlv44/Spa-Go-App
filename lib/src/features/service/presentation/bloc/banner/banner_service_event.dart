// presentation/bloc/banner_service_event.dart
part of 'banner_service_bloc.dart';

abstract class BannerServiceEvent extends Equatable {
  const BannerServiceEvent();

  @override
  List<Object?> get props => [];
}

class LoadBannerServicesEvent extends BannerServiceEvent {}
