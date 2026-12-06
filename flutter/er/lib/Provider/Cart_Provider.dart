import 'package:er/Models/Cart_Model.dart';
import 'package:er/Services/Cart_Services.dart';
import 'package:material_ui/material_ui.dart';

class CartProvider extends ChangeNotifier {
  CartsModel? cartsModel;
  Future<void> Get() async {
    cartsModel = await CartServices.get();
    notifyListeners();
  }

  Future<void> add({required int productId, required int quantity}) async {
    await CartServices.add(productId: productId, quantity: quantity);
    await Get();
    notifyListeners();
  }

  Future<void> update({required int quantity, required int id}) async {
    await CartServices.Update(id: id, quantity: quantity);
    await Get();
    notifyListeners();
  }
}
