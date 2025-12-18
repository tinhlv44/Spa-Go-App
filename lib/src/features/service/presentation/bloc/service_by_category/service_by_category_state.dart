part of 'service_by_category_bloc.dart';

abstract class ServiceByCategoryState extends Equatable {
  const ServiceByCategoryState();

  @override
  List<Object?> get props => [];
}

class ServiceInitial extends ServiceByCategoryState {}

class ServiceLoading extends ServiceByCategoryState {}

class ServicesLoaded extends ServiceByCategoryState {
  final List<Service> services;
  const ServicesLoaded(this.services);

  @override
  List<Object?> get props => [services];
}

class ServiceLoaded extends ServiceByCategoryState {
  final Service service;
  const ServiceLoaded(this.service);

  @override
  List<Object?> get props => [service];
}

class ServiceError extends ServiceByCategoryState {
  final String message;
  const ServiceError(this.message);

  @override
  List<Object?> get props => [message];
}
