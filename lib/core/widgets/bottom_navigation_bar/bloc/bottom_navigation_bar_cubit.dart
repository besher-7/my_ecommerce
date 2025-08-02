import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_ecommerce/core/widgets/bottom_navigation_bar/bloc/bottom_navigation_bar_state.dart';

class BottomNavigationBarCubit extends Cubit<ChangeBottomNavigationIndexState> {
  BottomNavigationBarCubit()
      : super(ChangeBottomNavigationIndexState(pageIndex: 0));

  void changePageIndex({required int newPageIndex}) {
    emit(ChangeBottomNavigationIndexState(pageIndex: newPageIndex));
  }
}
