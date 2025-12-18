import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spa_time_app/src/features/service/domain/usecases/get_services_by_category_usecase.dart';
import '../../../domain/entities/service.dart';

part 'service_by_category_event.dart';
part 'service_by_category_state.dart';

class ServiceByCategoryBloc
    extends Bloc<ServiceByCategoryEvent, ServiceByCategoryState> {
  final GetServicesByCategoryUsecase getServicesByCategoryUsecase;

  ServiceByCategoryBloc({required this.getServicesByCategoryUsecase})
    : super(ServiceInitial()) {
    on<GetServiceByCategoryEvent>(_onGetServicesByCategory);
  }

  Future<void> _onGetServicesByCategory(
    GetServiceByCategoryEvent event,
    Emitter<ServiceByCategoryState> emit,
  ) async {
    emit(ServiceLoading());

    final result = await getServicesByCategoryUsecase(event.categoryId);

    result.fold(
      (failure) => emit(ServiceError(failure.message)),
      (services) => emit(ServicesLoaded(services)),
    );
  }
}
