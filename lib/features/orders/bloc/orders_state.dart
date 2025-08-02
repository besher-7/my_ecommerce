import '../models/get_orders_response_model.dart';

abstract class OrdersState {}

final class OrdersInitial extends OrdersState {}

class GetOrdersLoadingState extends OrdersState {}

class GetOrdersSuccessState extends OrdersState {
  GetOrdersResponseModel getCategoriesResponseModel;
  GetOrdersSuccessState({required this.getCategoriesResponseModel});
}

class GetOrdersErrorState extends OrdersState {
  String errorMsg;
  GetOrdersErrorState({required this.errorMsg});
}
