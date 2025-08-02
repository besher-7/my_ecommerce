import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:my_ecommerce/core/constants/app_const.dart';

import '../models/login_model.dart';
import '../models/register_model.dart';

class AuthServerManager {
  Future<LoginModel> login(String emailAddress, String password) async {
    Map<String, String> myData = {"email": emailAddress, "password": password};

    final http.Response response = await http.post(
        Uri.parse('${AppConstants.baseURL}login'),
        body: myData,
        headers: {"Accept": "application/json"});

    Map<String, dynamic> data = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return LoginModel.fromJson(data);
    } else {
      throw (data["message"]);
    }
  }

  Future<RegisterModel> register(String fullName, String email, String password,
      String confirmPassword) async {
    Map<String, String> myData = {
      "email": email,
      "name": fullName,
      "password": password,
      "password_confirmation": confirmPassword
    };

    final http.Response response = await http.post(
        Uri.parse('${AppConstants.baseURL}register'),
        body: myData,
        headers: {"Accept": "application/json"});

    Map<String, dynamic> data = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return RegisterModel.fromJson(data);
    } else {
      throw (data["message"]);
    }
  }
}
