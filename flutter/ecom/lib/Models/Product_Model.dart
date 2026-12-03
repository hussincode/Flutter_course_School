class ProductModel {
  bool status;
  String message;
  List<dynamic> Data;
  ProductModel({
    required this.Data,
    required this.message,
    required this.status,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      Data: json['data'],
      message: json['message'],
      status: json['status'],
    );
  }
}
