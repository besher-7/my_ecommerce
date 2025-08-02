import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_ecommerce/core/widgets/bottom_navigation_bar/bloc/bottom_navigation_bar_state.dart';

import 'gender_state.dart';

class GenderCubit extends Cubit<ChangeGenderState> {
  GenderCubit() : super(ChangeGenderState(gender: 'Male' /*AppStrings.male*/));

  void changeGender({required String newGender}) {
    emit(ChangeGenderState(gender: newGender));
  }
}
