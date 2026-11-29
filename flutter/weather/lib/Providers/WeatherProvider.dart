import 'package:flutter/material.dart';
import 'package:weather/Models/WeatherModel.dart';
import 'package:weather/Services/WeatherServices.dart';

class WeatherProvider extends ChangeNotifier {
  Weathermodel? weathermodel;

  Future<void> Fetch() async {
    weathermodel = await Weatherservices.getAll();
    notifyListeners();
  }
}
