// presentation/bloc/banner_service_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:spa_time_app/src/features/service/domain/usecases/get_banner_services.dart';

import '../../../../../core/usecase/usecase.dart';
import '../../../domain/entities/service.dart';

part 'banner_service_event.dart';
part 'banner_service_state.dart';

class BannerServiceBloc extends Bloc<BannerServiceEvent, BannerServiceState> {
  final GetBannerServices getBannerServices;

  BannerServiceBloc({required this.getBannerServices})
    : super(BannerServiceInitial()) {
    on<LoadBannerServicesEvent>(_onLoadBannerServices);
  }

  Future<void> _onLoadBannerServices(
    LoadBannerServicesEvent event,
    Emitter<BannerServiceState> emit,
  ) async {
    emit(BannerServiceLoading());

    final result = await getBannerServices(NoParams());

    result.fold(
      (failure) => emit(BannerServiceError(failure.message)),
      (services) => emit(BannerServiceLoaded(services)),
    );
  }
}
