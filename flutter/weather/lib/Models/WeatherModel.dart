import 'dart:convert';

class Weathermodel {
  List<dynamic> countries;
  Weathermodel({required this.countries});
  factory Weathermodel.fromJson(Map<String, dynamic> Json) {
    return Weathermodel(countries: Json['country']);
  }
}
