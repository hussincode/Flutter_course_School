import 'package:flutter/material.dart';
import 'package:ll/Models/LibModel.dart';
import 'package:ll/Services/LibService.dart';

class Lib extends ChangeNotifier {
  Libmodel? libmodel;
  Future<void> GetAll() async {
    libmodel = await Libservice.GetLib();
    notifyListeners();
  }
}
