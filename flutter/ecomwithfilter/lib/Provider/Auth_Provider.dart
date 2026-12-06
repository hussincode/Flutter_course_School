import 'package:ecomwithfilter/Models/Auth_Model.dart';
import 'package:ecomwithfilter/Services/Auth_Services.dart';
import 'package:material_ui/material_ui.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;
  Future<void> Login({required String email, required String password}) async {
    authModel = await AuthServices.Login(email: email, password: password);
    notifyListeners();
  }

  Future<void> Reg({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    authModel = await AuthServices.Reg(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
    notifyListeners();
  }
}
