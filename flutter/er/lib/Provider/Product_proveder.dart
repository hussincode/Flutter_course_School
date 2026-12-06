import 'package:er/Models/Produc_Model.dart';
import 'package:er/Services/Produc_service.dart';
import 'package:flutter/widgets.dart';

class ProductProveder extends ChangeNotifier {
  ProductsModel? producModel;
  Future<void> Get() async {
    producModel = await ProducService.Get();
    notifyListeners();
  }
}
