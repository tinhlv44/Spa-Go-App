import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/usecase/usecase.dart';
import '../../../domain/entities/service.dart';
import '../../../domain/usecases/get_services_usecase.dart';

part 'services_event.dart';
part 'services_state.dart';

class ServicesBloc extends Bloc<ServiceEvent, ServiceState> {
  final GetServicesUsecase getServicesUseCase;

  ServicesBloc({required this.getServicesUseCase}) : super(ServiceInitial()) {
    on<FetchServices>(_onFetchServices);
  }

  Future<void> _onFetchServices(
    FetchServices event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());

    final result = await getServicesUseCase(NoParams());

    result.fold(
      (failure) => emit(ServiceError(failure.message)),
      (services) => emit(ServicesLoaded(services)),
    );
  }
}
