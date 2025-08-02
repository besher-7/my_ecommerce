import 'dart:convert';

import '../models/get_categories_response_model.dart';
import 'package:http/http.dart' as http;

class HomeServerManager {
  Future<GetCategoriesResponseModel> getCategories() async {
    final http.Response response = await http.get(
      Uri.parse(
          'https://dummyjson.com/products'), /*headers: {"Accept": "application/json"}*/
    );

    Map<String, dynamic> data = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return GetCategoriesResponseModel.fromJson(data);
    } else {
      throw (data["message"]);
    }
  }
}
