import 'package:dio/dio.dart';
import 'package:ecommers/Models/Auth_Model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio _dio = Dio();
  static Future<AuthModel> Login({
    required String Email,
    required String password,
  }) async {
    try {
      Response response = await _dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": Email, "password": password},
      );
      AuthModel Result = AuthModel.fromJson(response.data);
      final pref = await SharedPreferences.getInstance();
      if (Result.Status) {
        await pref.setString("Token", response.data['data']['token']);
      }
      return Result;
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<AuthModel> Reg({
    required String Name,
    required String Email,
    required String Phone,
    required String Password,
  }) async {
    try {
      Response response = await _dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          'name': Name,
          'phone': Phone,
          'email': Email,
          'password': Password,
        },
      );
      return AuthModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
