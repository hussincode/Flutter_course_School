import 'package:dio/dio.dart';
import 'package:weather/Models/WeatherModel.dart';

class Weatherservices {
  static Dio _dio = Dio();
  static Future<Weathermodel> getAll() async {
    try {
      final RS = await _dio.get(
        "https://iats.runasp.net/api/Country/GetCountries",
      );
      return Weathermodel.fromJson(RS.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
