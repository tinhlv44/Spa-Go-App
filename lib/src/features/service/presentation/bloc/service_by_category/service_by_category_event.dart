part of 'service_by_category_bloc.dart';

abstract class ServiceByCategoryEvent extends Equatable {
  const ServiceByCategoryEvent();

  @override
  List<Object?> get props => [];
}

class GetServiceByCategoryEvent extends ServiceByCategoryEvent {
  final String categoryId;

  const GetServiceByCategoryEvent(this.categoryId);
  @override
  List<Object?> get props => [categoryId];
}
