import 'package:flutter/widgets.dart';
import 'package:random_user_app/Model/UsersModel.dart';
import 'package:random_user_app/Services/UsesServices.dart';

class UsersProvider extends ChangeNotifier {
  Usersmodel? usersmodel;
  bool isloading = false;

  getUser() async {
    isloading = true;
    notifyListeners();

    try {
      usersmodel = await Usesservices.getUsers();
    } catch (e) {
      print(e);
    }
    isloading = false;
    notifyListeners();
  }
}
