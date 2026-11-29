import 'package:material_ui/material_ui.dart';
import 'package:moon/Models/AuthModel.dart';
import 'package:moon/Services/AuthServices.dart';

class Authprovider extends ChangeNotifier {
  Authmodel? authmodel;
  Future<void> Login({required String email, required String password}) async {
    authmodel = await AuthServices.login(email: email, password: password);
    notifyListeners();
  }

  Future<void> signup({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    authmodel = await AuthServices.reg(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    notifyListeners();
  }
}
