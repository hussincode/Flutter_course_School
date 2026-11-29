import 'package:dio/dio.dart';
import 'package:moon/Models/Cart_Model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartServices {
  static final Dio _Dio = Dio();
  static Future<CartModel> getCartitrms()async{
    try{
      var tokenSer= SharedPreferences.getInstance();
      var token = await tokenSer
      var response = await _Dio.get("https://e-shoppingapi.runasp.net/api/Cart",
      options: Options(
        headers: {
          "Authorization":"Bearer$tokenSer"
        }
      ))
    }
  }
}
