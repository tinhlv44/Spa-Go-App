import 'package:flutter_bloc/flutter_bloc.dart';

class SheetCubit extends Cubit<double> {
  SheetCubit() : super(0.0); // 0 = sheet ẩn

  void updateExtent(double extent) => emit(extent);
  void hide() => emit(0.0);
}
