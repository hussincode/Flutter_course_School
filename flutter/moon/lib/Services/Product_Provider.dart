import 'package:dio/dio.dart';
import 'package:moon/Models/Product_Model.dart';

class ProductServices {
  static final Dio _dio = Dio();

  static Future<List<ProductModel>> getProducts() async {
    Response response = await _dio.get(
      "https://e-shoppingapi.runasp.net/api/products",
    );

    List products = response.data['data'];


    return products.map((e) => ProductModel.fromJson(e)).toList();
  }
}


