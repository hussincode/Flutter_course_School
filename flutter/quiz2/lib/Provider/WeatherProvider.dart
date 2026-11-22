import 'package:flutter/widgets.dart';
import 'package:quiz2/Models/WeatherModel.dart';
import 'package:quiz2/Services/WeatherServices.dart';


class Weatherprovider extends ChangeNotifier {
  Weathermodel? weathermodel;
  bool isloading = false;

  getweather() async {
    isloading = true;
    notifyListeners();

    try {
      weathermodel = await Weatherservices.getweather();
    } catch (e) {
      print(e);
    }
    isloading = false;
    notifyListeners();
  }
}
