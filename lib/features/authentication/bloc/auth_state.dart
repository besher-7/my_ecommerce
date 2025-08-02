import '../models/login_model.dart';
import '../models/register_model.dart';

abstract class AuthState {}

class InitialAuthState extends AuthState {}

class LoginLoadingState extends AuthState {}

class LoginSuccessState extends AuthState {
  LoginModel loginModel;
  LoginSuccessState({required this.loginModel});
}

class LoginErrorState extends AuthState {
  String errorMsg;
  LoginErrorState(this.errorMsg);
}

class RegisterLoadingState extends AuthState {}

class RegisterSuccessState extends AuthState {
  RegisterModel registerModel;
  RegisterSuccessState({required this.registerModel});
}

class RegisterErrorState extends AuthState {
  String errorMsg;
  RegisterErrorState(this.errorMsg);
}
