import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/service.dart';
import '../../../domain/usecases/get_recommend.dart';

part 'service_recommend_event.dart';
part 'service_recommend_state.dart';

class ServiceRecommendBloc
    extends Bloc<ServiceRecommendEvent, ServiceRecommendState> {
  final GetRecommendUsecase getRecommendUsecase;

  ServiceRecommendBloc({required this.getRecommendUsecase})
    : super(ServiceRecommendInitial()) {
    on<GetRecommendEvent>(_onGetRecommend);
  }

  Future<void> _onGetRecommend(
    GetRecommendEvent event,
    Emitter<ServiceRecommendState> emit,
  ) async {
    emit(ServiceRecommendLoading());

    final result = await getRecommendUsecase(event.serviceId);

    result.fold(
      (failure) => emit(ServiceRecommendError(failure.message)),
      (services) => emit(ServiceRecommendLoaded(services)),
    );
  }
}
