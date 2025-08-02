import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/get_notifications_response_model.dart';

class NotificationsServerManager {
  Future<GetNotificationsResponseModel> getNotifications() async {
    final http.Response response = await http.get(
      Uri.parse(
          'https://dummyjson.com/quotes'), /*headers: {"Accept": "application/json"}*/
    );

    Map<String, dynamic> data = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return GetNotificationsResponseModel.fromJson(data);
    } else {
      throw (data["message"]);
    }
  }
}
