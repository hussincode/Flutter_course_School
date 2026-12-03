import 'package:ecom/Models/Auth_Model.dart';
import 'package:ecom/Services/Auth_Services.dart';
import 'package:flutter/widgets.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;
  Future<void> Login({required String Password, required String Email}) async {
    authModel = await AuthServices.Login(email: Email, password: Password);
    notifyListeners();
  }

  Future<void> Reg({
    required String Name,
    required String Phone,
    required String Password,
    required String Email,
  }) async {
    authModel = await AuthServices.Reg(
      email: Email,
      name: Name,
      password: Password,
      phone: Phone,
    );
    notifyListeners();
  }
}
