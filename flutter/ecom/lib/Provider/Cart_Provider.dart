import 'package:ecom/Models/Cart_model.dart';
import 'package:ecom/Services/Cart_Services.dart';
import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;
  Future<void> Get() async {
    cartModel = await CartServices.Get();
    notifyListeners();
  }

  Future<void> Add({required int productId, required int quantity}) async {
    await CartServices.Add(productId: productId, quantity: quantity);
    await Get();
    notifyListeners();
  }
  Future<void> updateQuantity({required int id, required int Quantity}) async {
    try {
      await CartServices.update(Id: id, Quantity: Quantity);

      await Get();
    } catch (e) {
      print("Update Quantity Error: $e");
    }
  }

  Future<void> Delete({required int id}) async {
    try {
      await CartServices.Delete(id: id);

      await Get();
    } catch (e) {
      print("Update Quantity Error: $e");
    }
  }
}
