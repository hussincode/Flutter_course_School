import 'package:dio/dio.dart';
import 'package:random_user_app/Model/UsersModel.dart';

class Usesservices {
  static Dio dio = Dio();

  static Future<Usersmodel> getUsers() async {
    Response rs = await dio.get("https://randomuser.me/api/?results=10");
    return Usersmodel.fromJson(rs.data);
  }
}
