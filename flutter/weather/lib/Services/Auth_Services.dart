import 'package:dio/dio.dart';
import 'package:weather/Models/Auth_Model.dart';

class AuthServices {
  static final Dio _dio = Dio();
  static Future<AuthModel> reg({
    required String Name,
    required String Email,
    required String Phone,
    required String Password,
  }) async {
    Response RS = await _dio.post(
      "https://elsewedyteam.runasp.net/api/Register/AddUser",
      data: {
        'Name': Name,
        'Email': Email,
        'Phone': Phone,
        'Password': Password,
      },
    );
    return AuthModel.fromJson(RS.data);
  }

  static Future<AuthModel> login({
    required String Email,
    required String Password,
  }) async {
    Response RS = await _dio.post(
      "https://elsewedyteam.runasp.net/api/Login/CheckUser",
      data: {'Email': Email, 'Password': Password},
    );
    return AuthModel.fromJson(RS.data);
  }
}
