import 'package:er/Models/Auth_Model.dart';
import 'package:er/Services/Auth_Services.dart';
import 'package:material_ui/material_ui.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;
  Future<AuthModel> Login({
    required String email,
    required String password,
  }) async {
    authModel = await AuthServices.Login(email: email, password: password);
    return authModel!;
  }

  Future<AuthModel> Reg({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      authModel = await AuthServices.Reg(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );
      print(authModel!.status);
      return authModel!;
    } catch (e) {
      debugPrint(e.toString());
      return authModel!;
    }
  }
}
