import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:todolist/Models/ToDoListModel.dart';
import 'package:todolist/Models/ToDoListModelPost.dart';

class Todolistservices {
  static Dio _dio = Dio();
  static Future<Todolistmodelpost> Create({
    required String Title,
    String? Description,
  }) async {
    try {
      Response RS = await _dio.post(
        "https://mytodoapi.runasp.net/api/TodoItems",
        data: {"title": Title, "description": Description},
      );
      return Todolistmodelpost.fromJson(RS.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<Todolistmodel> Get() async {
    try {
      Response RS = await _dio.get(
        "https://mytodoapi.runasp.net/api/TodoItems",
      );
      return Todolistmodel.fromJson(RS.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
