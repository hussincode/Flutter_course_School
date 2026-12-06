import 'package:dio/dio.dart';
import 'package:ecom/Models/Auth_Model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static final Dio _dio = Dio();
  static Future<AuthModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      print(email);
      print(password);
      Response response = await _dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );
      print(response.data);
      AuthModel result = AuthModel.fromJson(response.data);
      SharedPreferences pref = await SharedPreferences.getInstance();
      if (result.status) {
        await pref.setString("Token", response.data['data']['token']);
      }
      return result;
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<AuthModel> Reg({
    required String email,
    required String name,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await _dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "email": email,
          "password": password,
          "name": name,
          "Phone": phone,
        },
      );
      return AuthModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
