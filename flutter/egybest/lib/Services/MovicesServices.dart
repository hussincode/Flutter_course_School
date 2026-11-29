import 'package:dio/dio.dart';
import 'package:egybest/Models/MoviesModel.dart';

class Movicesservices {
  static Dio _dio = Dio();
  static Future<Moviesmodel> GetAll() async {
    try {
      Response RS = await _dio.get("https://apimovie.runasp.net/api/Movies");
      return Moviesmodel.fromJson(RS.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<dynamic> Add({
    required String CustomerName,
    required int seatId,
    required int movieId,
  }) async {
    try {
      Response Rs = await _dio.post(
        "https://apimovie.runasp.net/api/Bookings",
        data: {
          "movieId": movieId,
          "seatId": seatId,
          "customerName": CustomerName,
        },
      );

      print(Rs.data);

      return Rs.data;
    } catch (e) {
      throw Exception(e);
    }
  }
}
