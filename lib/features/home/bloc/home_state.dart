import '../models/get_categories_response_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class GetCategoriesLoading extends HomeState {}

class GetCategoriesSuccess extends HomeState {
  GetCategoriesResponseModel getCategoriesResponseModel;
  GetCategoriesSuccess({required this.getCategoriesResponseModel});
}

class GetCategoriesError extends HomeState {
  String errorMsg;
  GetCategoriesError({required this.errorMsg});
}
