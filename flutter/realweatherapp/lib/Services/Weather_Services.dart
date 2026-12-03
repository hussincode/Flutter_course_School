import 'package:dio/dio.dart';
import 'package:realweatherapp/Models/Weather_Model.dart';

class WeatherServices {
  static Dio _dio = Dio();
  static Future<WeatherModel> Get({required String Cname}) async {
    try {
      Response RS = await _dio.get(
        "https://api.weatherapi.com/v1/forecast.json?key=83fd82f0603846f2bc3140520231703&q=$Cname&days=1",
      );
      return WeatherModel.fromJson(RS.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
