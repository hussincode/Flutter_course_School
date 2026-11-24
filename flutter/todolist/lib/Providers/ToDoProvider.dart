import 'package:flutter/foundation.dart';
import 'package:todolist/Models/ToDoListModel.dart';
import 'package:todolist/Services/ToDoListServices.dart';

class Todoprovider extends ChangeNotifier {
  Todolistmodel? todolistmodel;
  bool isloading = false;

  Future<void> GetToDoList() async {
    isloading = true;
    notifyListeners();

    todolistmodel = await Todolistservices.Get();

    isloading = false;
    notifyListeners();
  }

  Future<void> AddToDoList(String title, String description) async {
    await Todolistservices.Create(Title: title, Description: description);
    await GetToDoList();
  }







  
}
