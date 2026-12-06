import 'package:dio/dio.dart';
import 'package:er/Models/Cart_Model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartServices {
  static Dio _dio = Dio();
  static Future<String> getToken() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString("Token") ?? " ";
  }

  static Future<CartsModel> get() async {
    try {
      final token = await getToken();
      Response response = await _dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return CartsModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> add({
    required int productId,
    required int quantity,
  }) async {
    try {
      final token = await getToken();
      Response response = await _dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        data: {'ProductId': productId, 'Quantity': quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> Update({required int quantity, required int id}) async {
    try {
      final token = await getToken();
      Response response = await _dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$id",
        data: {'Quantity': quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }
}
