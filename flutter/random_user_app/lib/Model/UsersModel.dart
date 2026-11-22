import 'package:flutter/widgets.dart';

class Usersmodel {
   List<dynamic> results;
   Usersmodel({required this.results});
  factory Usersmodel.fromJson(Map<String, dynamic> json) {
    return Usersmodel(results: json["results"]);
  }
}
