import 'package:dio/dio.dart';
import 'package:libwithflutter/Models/Auth_Model.dart';

class AuthService {
  static Dio _dio = Dio();
  static Future<AuthModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await _dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
        data: {'email': email, 'password': password},
      );
      return AuthModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<AuthModel> Reg({
    required String email,
    required String Phone,
    required String name,
    required String password,
  }) async {
    try {
      Response response = await _dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
        data: {
          'email': email,
          'password': password,
          'name': name,
          'phone': Phone,
        },
      );
      return AuthModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
