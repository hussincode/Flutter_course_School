import 'package:blog/Models/Auth/RegisterModel.dart';
import 'package:dio/dio.dart';

class AuthService {
  final Dio dio = Dio();
  Future<RegisterModel> registration({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    Response RS = await dio.post(
      "https://elsewedyteam.runasp.net/api/Register/AddUser",
      data: {
        'Name': name,
        'Email': email,
        'Phone': phone,
        'Password': password,
      },
    );
    return RegisterModel.fromJson(RS.data);
  }

  Future<RegisterModel> login({
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      'https://elsewedyteam.runasp.net/api/Login/CheckUser',
      data: {'Email': email, 'Password': password},
    );

    return RegisterModel.fromJson(response.data);
  }
}
