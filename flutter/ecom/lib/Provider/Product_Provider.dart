import 'package:ecom/Services/Produc_Service.dart';
import 'package:flutter/foundation.dart';

class ProductProvider extends ChangeNotifier {
  List<dynamic> products = [];
  Future<void> Get() async {
    final response = await ProducService.Get();
    products = response.Data;
    notifyListeners();
  }
}
