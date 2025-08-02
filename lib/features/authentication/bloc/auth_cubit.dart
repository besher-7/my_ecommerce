import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_ecommerce/features/authentication/server_manager/auth_server_manager.dart';

import '../models/login_model.dart';
import '../models/register_model.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(InitialAuthState());

  AuthServerManager authServerManager = AuthServerManager();

  void login(String email, String password) async {
    emit(LoginLoadingState());
    try {
      LoginModel x = await authServerManager.login(email, password);
      emit(LoginSuccessState(loginModel: x));
    } catch (e) {
      emit(LoginErrorState(e.toString()));
    }
  }

  void register(String fullName, String email, String password,
      String confirmPassword) async {
    emit(RegisterLoadingState());
    try {
      RegisterModel x = await authServerManager.register(
          fullName, email, password, confirmPassword);
      emit(RegisterSuccessState(registerModel: x));
    } catch (e) {
      emit(RegisterErrorState(e.toString()));
    }
  }
}
