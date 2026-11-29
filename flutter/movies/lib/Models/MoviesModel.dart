import 'dart:convert';

import 'package:flutter/foundation.dart';

class Moviesmodel {
  bool Status;
  String Message;
  List<dynamic> movies;
  Moviesmodel({
    required this.Message,
    required this.Status,
    required this.movies,
  });
  factory Moviesmodel.fromJson(Map<String, dynamic> Json) {
    return Moviesmodel(
      Message: Json['message'],
      Status: Json['status'],
      movies: Json['data'],
    );
  }
}
