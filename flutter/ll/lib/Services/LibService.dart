import 'package:dio/dio.dart';
import 'package:ll/Models/LibModel.dart';

class Libservice {
  static Dio _dio = Dio();
  static Future<Libmodel> GetLib() async {
    final Response = await _dio.get(
      "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks",
    );
    return Libmodel.fromJson(Response.data);
  }
}
