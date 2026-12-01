import 'package:dio/dio.dart';
import 'package:moon/Models/CartModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartServices {
  static final Dio _Dio = Dio();

  static Future<String> getToken() async {
    SharedPreferences tokenSer = await SharedPreferences.getInstance();
    return tokenSer.getString("Token") ?? "";
  }

  static Future<Cartmodel> getCartItems() async {
    try {
      String token = await getToken();

      Response response = await _Dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print(response.data);
      return Cartmodel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> postCartItems({
    required int ProductId,
    required int Quantity,
  }) async {
    try {
      String token = await getToken();

      await _Dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        data: {"ProductId": ProductId, "Quantity": Quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> update({required int Id, required int Quantity}) async {
    try {
      String token = await getToken();

      var x = await _Dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$Id",
        data: {"quantity": Quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }
  static Future<void> Delete({required int id})async{
    try {
      String token = await getToken();

      var x = await _Dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$id",
        
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }
}
