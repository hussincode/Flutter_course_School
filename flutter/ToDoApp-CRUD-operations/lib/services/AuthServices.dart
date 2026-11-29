import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todoapp/models/AuthModel.dart';

class AuthServices {
  static final Dio _dio = Dio();
  static Future<Authmodel> reg({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    Response RS = await _dio.post(
      "https://elsewedyteam.runasp.net/api/Register/AddUser",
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
      "https://elsewedyteam.runasp.net/api/Login/CheckUser",
      data: {"Email": email, "Password": password},
    );
    Authmodel result = Authmodel.fromJson(RS.data);    
      SharedPreferences prefs = await SharedPreferences.getInstance();
    if (result.Status) {
      await prefs.setString("Token", RS.data['data']['token']);
    }
    return result;
  }
}
