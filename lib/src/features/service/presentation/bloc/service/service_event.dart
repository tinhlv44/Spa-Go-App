part of 'service_bloc.dart';

abstract class ServiceEvent extends Equatable {
  const ServiceEvent();

  @override
  List<Object?> get props => [];
}

class FetchService extends ServiceEvent {
  final String id;
  const FetchService({required this.id});

  @override
  List<Object?> get props => [id];
}
