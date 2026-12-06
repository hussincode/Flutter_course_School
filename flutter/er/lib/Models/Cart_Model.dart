import 'package:er/Models/Produc_Model.dart';

class CartModel {
  int id;
  int producid;
  String productName;
  String image;
  int quantity;
  CartModel({
    required this.id,
    required this.image,
    required this.producid,
    required this.productName,
    required this.quantity,
  });
}

class CartsModel {
  final List<CartModel> Products;
  CartsModel({required this.Products});
  factory CartsModel.fromJson(Map<String, dynamic> json) {
    final templist = (json['data'] as List)
        .map<CartModel>(
          (cart) => CartModel(
            id: cart['id'],
            image: cart['image'],
            producid: cart['productId'],
            productName: cart['productName'],
            quantity: cart['quantity'],
          ),
        )
        .toList();
    return CartsModel(Products: templist);
  }
}
