import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/service.dart';
import '../../../domain/usecases/get_service_usecase.dart';

part 'service_event.dart';
part 'service_state.dart';

class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  final GetServiceUsecase getServiceUseCase;

  ServiceBloc({required this.getServiceUseCase}) : super(ServiceInitial()) {
    on<FetchService>(_onFetchService);
  }

  Future<void> _onFetchService(
    FetchService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());

    final result = await getServiceUseCase(event.id);

    result.fold(
      (failure) => emit(ServiceError(failure.message)),
      (service) => emit(ServiceLoaded(service)),
    );
  }
}
