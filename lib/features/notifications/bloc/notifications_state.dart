import '../models/get_notifications_response_model.dart';

abstract class NotificationsState {}

class NotificationsInitial extends NotificationsState {}

class GetNotificationsLoading extends NotificationsState {}

class GetNotificationsSuccess extends NotificationsState {
  GetNotificationsResponseModel getCategoriesResponseModel;
  GetNotificationsSuccess({required this.getCategoriesResponseModel});
}

class GetNotificationsError extends NotificationsState {
  String errorMsg;
  GetNotificationsError({required this.errorMsg});
}
