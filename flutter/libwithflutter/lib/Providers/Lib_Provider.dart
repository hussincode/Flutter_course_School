import 'package:libwithflutter/Models/Lib_Model.dart';
import 'package:libwithflutter/Services/Lib_Services.dart';
import 'package:material_ui/material_ui.dart';

class LibProvider extends ChangeNotifier {
  Libsmodel? libsmodel;
  Future<void> Get() async {
    libsmodel = await LibServices.Get();
    notifyListeners();
  }

  Future<void> GetSeearch({required String Titel}) async {
    libsmodel = await LibServices.GetSearch(title: Titel);
    notifyListeners();
  }
}
