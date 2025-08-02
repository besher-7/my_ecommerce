import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_ecommerce/core/widgets/custom_text_form_field/bloc/text_form_field_state.dart';

class TextFormFieldCubit extends Cubit<TextFormFieldState> {
  TextFormFieldCubit() : super(InitialTextFormField());

  bool isVisiblePassword = false;
  bool isVisibleConfirmPassword = false;

  void changeVisiblePasswordState() {
    isVisiblePassword = !isVisiblePassword;
    emit(ChangeVisibleState());
  }

  void changeVisibleConfirmPasswordState() {
    isVisibleConfirmPassword = !isVisibleConfirmPassword;
    emit(ChangeVisibleState());
  }
}
