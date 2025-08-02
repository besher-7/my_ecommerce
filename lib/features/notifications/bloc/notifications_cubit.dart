import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/get_notifications_response_model.dart';
import '../server_manager/notifications_server_manager.dart';
import 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(NotificationsInitial());

  NotificationsServerManager notificationsServerManager =
      NotificationsServerManager();

  void getNotifications() async {
    emit(GetNotificationsLoading());
    try {
      GetNotificationsResponseModel x =
          await notificationsServerManager.getNotifications();
      emit(GetNotificationsSuccess(getCategoriesResponseModel: x));
    } catch (e) {
      emit(GetNotificationsError(errorMsg: e.toString()));
    }
  }
}
