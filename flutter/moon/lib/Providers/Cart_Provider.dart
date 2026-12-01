import 'package:material_ui/material_ui.dart';
import 'package:moon/Models/CartModel.dart';
import 'package:moon/Services/Cart_Services.dart';

class CartProvider extends ChangeNotifier {
  Cartmodel? cartModel;

  Future getAll() async {
    cartModel = await CartServices.getCartItems();
    notifyListeners();
  }

  Future<void> add({required int ProductId, required int Quantity}) async {
    await CartServices.postCartItems(ProductId: ProductId, Quantity: Quantity);
    await getAll();
    notifyListeners();
  }

  Future<void> updateQuantity({required int id, required int Quantity}) async {
    try {
      await CartServices.update(Id: id, Quantity: Quantity);

      await getAll();
    } catch (e) {
      print("Update Quantity Error: $e");
    }
  }
  Future<void> Delete({required int id}) async {
    try {
      await CartServices.Delete(id: id);

      await getAll();
    } catch (e) {
      print("Update Quantity Error: $e");
    }
  }


}
