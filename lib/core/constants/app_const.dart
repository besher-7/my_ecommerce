import 'package:get_storage/get_storage.dart';

final box = GetStorage();

class AppConstants {
  //Fonts
  static const String circularSTD = 'CircularSTD';

  //Storage
  static const String isFirstOpen = 'isFirstOpen';
  static const String tokenLoggedIn = 'tokenLoggedIn';

  static const String baseURL = "http://testflutter.aboodm.com/api/";

  static final List<String> ages = [
    '1 - 15 years',
    '16 - 30 years',
    '31 - 45 years',
    '46 - 70 years',
    '71 - 90 years',
  ];

  static final List<String> gender = [
    'Men',
    'Women',
  ];

  static final List<String> orderStatus = [
    'Processing',
    'Shipped',
    'Delivered',
    'Returned',
    'Canceled',
  ];
}
