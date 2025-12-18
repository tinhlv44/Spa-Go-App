part of 'service_recommend_bloc.dart';

abstract class ServiceRecommendEvent extends Equatable {
  const ServiceRecommendEvent();

  @override
  List<Object?> get props => [];
}

class GetRecommendEvent extends ServiceRecommendEvent {
  final String serviceId;

  const GetRecommendEvent(this.serviceId);

  @override
  List<Object?> get props => [serviceId];
}
