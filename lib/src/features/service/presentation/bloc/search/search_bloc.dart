// presentation/bloc/search_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/service.dart';
import '../../../domain/usecases/recommend_services.dart';
import '../../../domain/usecases/search_services.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchServicesUseCase searchServicesUseCase;
  final RecommendServicesUseCase recommendServicesUseCase;

  SearchBloc({
    required this.searchServicesUseCase,
    required this.recommendServicesUseCase,
  }) : super(SearchInitial()) {
    on<SearchTextChangedEvent>(_onSearchChanged);
    on<ClearSearchEvent>(_onClear);
  }

  Future<void> _onSearchChanged(
    SearchTextChangedEvent event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(SearchInitial());
      return;
    }

    emit(SearchLoading());

    final searchResult = await searchServicesUseCase(event.query);
    final recommendResult = await recommendServicesUseCase(event.query);

    searchResult.fold((failure) => emit(SearchError(failure.message)), (
      services,
    ) {
      recommendResult.fold(
        (failure) => emit(SearchError(failure.message)),
        (recommended) =>
            emit(SearchLoaded(services: services, recommended: recommended)),
      );
    });
  }

  void _onClear(ClearSearchEvent event, Emitter<SearchState> emit) {
    emit(SearchInitial());
  }
}
