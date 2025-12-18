import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/service.dart';
import '../../../domain/entities/spa.dart';

abstract class SpaDetailEvent {}

class LoadSpaDetail extends SpaDetailEvent {
  final String spaId;
  LoadSpaDetail(this.spaId);
}

abstract class SpaDetailState {}

class SpaDetailLoading extends SpaDetailState {}

class SpaDetailLoaded extends SpaDetailState {
  final Spa spa;
  final List<Service2> services;

  SpaDetailLoaded({required this.spa, required this.services});
}

class SpaDetailError extends SpaDetailState {
  final String message;
  SpaDetailError(this.message);
}

// Bloc giả định
class SpaDetailBloc extends Bloc<SpaDetailEvent, SpaDetailState> {
  SpaDetailBloc() : super(SpaDetailLoading()) {
    on<LoadSpaDetail>((event, emit) async {
      await Future.delayed(const Duration(seconds: 1));
      final spa = mockSpas.firstWhere(
        (s) => s.id == event.spaId,
        orElse: () => throw Exception('Spa không tồn tại'),
      );
      //final spa = mockSpas.where((s) => s.id == spaId).toList().firstOrNull;

      final spaServices = mockServices
          .where((service) => service.spaId == event.spaId)
          .toList();
      emit(SpaDetailLoaded(spa: spa, services: spaServices));
    });
  }
}
