import 'package:material_ui/material_ui.dart';
import 'package:moon/Models/Product_Model.dart';
import 'package:moon/Services/Product_Provider.dart';

class ProductProvider extends ChangeNotifier {
  List<ProductModel> products = [];

  Future<void> getProducts() async {
    products = await ProductServices.getProducts();

    notifyListeners();
  }
}
