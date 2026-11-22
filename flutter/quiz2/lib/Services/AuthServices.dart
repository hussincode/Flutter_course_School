import 'package:dio/dio.dart';
import 'package:quiz2/Models/AuthModel.dart';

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
    return Authmodel.fromJson(RS.data);
  }
}
