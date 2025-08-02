import 'package:flutter_bloc/flutter_bloc.dart';

import 'filters_state.dart';

class FiltersCubit extends Cubit<FiltersIndexState> {
  FiltersCubit() : super(FiltersIndexState(filterIndex: 0));

  void changeFilterIndex({required int newFilterIndex}) {
    emit(FiltersIndexState(filterIndex: newFilterIndex));
  }
}
