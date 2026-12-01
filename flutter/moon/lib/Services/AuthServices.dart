import 'package:dio/dio.dart';
import 'package:moon/Models/AuthModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static final Dio _dio = Dio();
  static Future<Authmodel> reg({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    Response RS = await _dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/register",
      data: {
        "Name": name,
        "Email": email,
        "Phone": phone,
        "Password": password,
      },
    );
    return Authmodel.fromJson(RS.data);
  }

  static Future<Authmodel> login({
    required String email,
    required String password,
  }) async {
    Response RS = await _dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/login",
      data: {"Email": email, "Password": password},
    );
    Authmodel result = Authmodel.fromJson(RS.data);    
      SharedPreferences prefs = await SharedPreferences.getInstance();
    if (result.Status) {
      await prefs.setString("Token", RS.data['data']['token']);
    }
    return result;
  }
}//habebey

// {
//    "Email": "TheDarkDuck@gmail.com",
//     "Password":"1234567890",
//     "Name" : "Hussin",
//     "Phone":"1234567890"
// }