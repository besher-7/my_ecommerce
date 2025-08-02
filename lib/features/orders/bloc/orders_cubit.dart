import 'package:bloc/bloc.dart';
import '../models/get_orders_response_model.dart';
import '../server_manager/order_server_manager.dart';
import 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit() : super(OrdersInitial());

  OrdersServerManager notificationsServerManager = OrdersServerManager();

  void getOrders(String filter) async {
    emit(GetOrdersLoadingState());
    try {
      GetOrdersResponseModel x =
          await notificationsServerManager.getOrders(filter);
      emit(GetOrdersSuccessState(getCategoriesResponseModel: x));
    } catch (e) {
      emit(GetOrdersErrorState(errorMsg: e.toString()));
    }
  }
}
