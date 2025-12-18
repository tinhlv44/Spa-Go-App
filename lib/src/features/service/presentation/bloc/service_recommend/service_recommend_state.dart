part of 'service_recommend_bloc.dart';

abstract class ServiceRecommendState extends Equatable {
  const ServiceRecommendState();

  @override
  List<Object?> get props => [];
}

class ServiceRecommendInitial extends ServiceRecommendState {}

class ServiceRecommendLoading extends ServiceRecommendState {}

class ServiceRecommendLoaded extends ServiceRecommendState {
  final List<Service> services;
  const ServiceRecommendLoaded(this.services);

  @override
  List<Object?> get props => [services];
}

class ServiceRecommendError extends ServiceRecommendState {
  final String message;
  const ServiceRecommendError(this.message);

  @override
  List<Object?> get props => [message];
}
