import 'package:libwithflutter/Models/Auth_Model.dart';
import 'package:libwithflutter/Services/Auth_service.dart';
import 'package:material_ui/material_ui.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;
  Future<void> login({required String email, required String password}) async {
    await AuthService.Login(email: email, password: password);
  }

  Future<void> Reg({
    required String email,
    required String Phone,
    required String name,
    required String password,
  }) async {
    await AuthService.Reg(
      email: email,
      Phone: Phone,
      name: name,
      password: password,
    );
  }
}
