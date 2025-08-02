import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/get_orders_response_model.dart';

class OrdersServerManager {
  Future<GetOrdersResponseModel> getOrders(String filter) async {
    //'https://dummyjson.com/quotes?statue=$filter'
    final http.Response response = await http.get(
      Uri.parse(
          'https://dummyjson.com/quotes'), /*headers: {"Accept": "application/json"}*/
    );

    Map<String, dynamic> data = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return GetOrdersResponseModel.fromJson(data);
    } else {
      throw (data["message"]);
    }
  }
}
