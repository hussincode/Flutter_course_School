import 'package:dio/dio.dart';
import 'package:libwithflutter/Models/Lib_Model.dart';

class LibServices {
  static Dio _dio = Dio();
  static Future<Libsmodel> Get() async {
    try {
      Response response = await _dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks",
      );
      return Libsmodel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<Libsmodel> GetSearch({required String title}) async {
    try {
      Response response = await _dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$title",
      );
      return Libsmodel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
