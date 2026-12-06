import 'package:dio/dio.dart';
import 'package:ecomwithfilter/Models/Auth_Model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static Dio _dio = Dio();

  static Future<AuthModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await _dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {'email': email, 'password': password},
      );
      AuthModel result = AuthModel.fromJson(response.data);
      SharedPreferences preferences = await SharedPreferences.getInstance();
      if (result.status) {
        await preferences.setString("Token", response.data['data']['Token']);
      }
      return result;
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<AuthModel> Reg({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      Response response = await _dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          'name': name,
          'email': email,
          'phone': phone,
          'password': password,
        },
      );
      return AuthModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
