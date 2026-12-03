import 'package:ecommers/Models/Auth_Model.dart';
import 'package:ecommers/Services/Auth_Service.dart';
import 'package:material_ui/material_ui.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;
  Future<void> Login({required String Email, required String password}) async {
    authModel = await AuthService.Login(Email: Email, password: password);
    notifyListeners();
  }

  Future<void> Reg({
    required String Name,
    required String Email,
    required String Phone,
    required String Password,
  }) async {
    authModel = await AuthService.Reg(
      Name: Name,
      Email: Email,
      Phone: Phone,
      Password: Password,
    );
    notifyListeners();
  }
}
