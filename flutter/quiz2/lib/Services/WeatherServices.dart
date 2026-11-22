import 'package:dio/dio.dart';
import 'package:quiz2/Models/WeatherModel.dart';

class Weatherservices {
  static Dio dio = Dio();

  static Future<Weathermodel> getweather() async {
    Response rs = await dio.get(" https://iats.runasp.net/api/Country/GetCountries");
    return Weathermodel.fromJson(rs.data);
  }
}
