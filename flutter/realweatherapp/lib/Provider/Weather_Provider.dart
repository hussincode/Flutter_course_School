import 'package:material_ui/material_ui.dart';
import 'package:realweatherapp/Models/Weather_Model.dart';
import 'package:realweatherapp/Services/Weather_Services.dart';

class WeatherProvider extends ChangeNotifier {
  WeatherModel? weatherModel;

  Future<void> GetData({required String Cname}) async {
    try {
      weatherModel = await WeatherServices.Get(Cname: Cname);
    } catch (e) {
      throw Exception(e);
    }
  }
}
