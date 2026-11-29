class CartModel {
  final int id;
  final int productId;
  final String productName;
  final double price;
  final String image;
  final String description;
  final int quantity;

  CartModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.image,
    required this.description,
    required this.quantity,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'],
      productId: json['productId'],
      productName: json['productName'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      description: json['description'],
      quantity: json['quantity'],
    );
  }
}
