import 'package:dio/dio.dart';
import 'package:ll/Models/AuthModel.dart';

class Authservice {
  static Dio _dio = Dio();

  static Future<Authmodel> login({
    required String Email,
    required String Password,
  }) async {
    try {
      Response response = await _dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
        data: {'Email': Email, 'password': Password},
      );
      return Authmodel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<Authmodel> Signin({
    required String Name,
    required String Email,
    required String Phone,
    required String Password,
  }) async {
    try {
      Response response = await _dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
        data: {
          'Name': Name,
          'Email': Email,
          'Phone': Phone,
          'Password': Password,
        },
      );
      return Authmodel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
