import 'package:dio/dio.dart';
import 'package:ecom/Models/Product_Model.dart';

class ProducService {
  static Dio _dio = Dio();
  static Future<ProductModel> Get() async {
    try {
      Response response = await _dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );
      return ProductModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
