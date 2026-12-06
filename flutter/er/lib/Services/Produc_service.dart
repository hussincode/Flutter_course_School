import 'package:dio/dio.dart';
import 'package:er/Models/Produc_Model.dart';

class ProducService {
  static final Dio _dio = Dio();
  static Future<ProductsModel> Get() async {
    Response response = await _dio.get(
      "https://e-shoppingapi.runasp.net/api/Products",
    );
    return ProductsModel.fromJson(response.data);
  }
}
