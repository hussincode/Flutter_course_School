import 'package:dio/dio.dart';
import 'package:ecom/Models/Cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartServices {
  static final Dio _dio = Dio();
  static Future<String> getToken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString("Token") ?? " ";
  }

  static Future<CartModel> Get() async {
    try {
      String token = await getToken();
      Response response = await _dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print(response.data);
      return CartModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> Add({
    required int productId,
    required int quantity,
  }) async {
    try {
      String token = await getToken();
      await _dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        data: {'ProductId': productId, 'Quantity': quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> update({required int Id, required int Quantity}) async {
    try {
      String token = await getToken();

      await _dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$Id",
        data: {"quantity": Quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> Delete({required int id}) async {
    try {
      String token = await getToken();

      await _dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$id",

        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }
}
