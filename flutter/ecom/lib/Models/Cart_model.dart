class CartModel {
  bool status;
  String message;
  List<dynamic> Data;
  CartModel({required this.Data, required this.message, required this.status});
  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      Data: json['data'],
      message: json['message'],
      status: json['status'],
    );
  }
}
