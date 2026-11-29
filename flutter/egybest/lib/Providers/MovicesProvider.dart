import 'package:egybest/Models/MoviesModel.dart';
import 'package:egybest/Services/MovicesServices.dart';
import 'package:flutter/foundation.dart';

class Movicesprovider extends ChangeNotifier {
  Moviesmodel? moviesmodel;
  bool Isloading = false;
  GetMovices() async {
    Isloading = true;

    try {
      moviesmodel = await Movicesservices.GetAll();
      notifyListeners();
    } catch (e) {
      print(e);
    }
    Isloading = false;
    notifyListeners();
  }

  Future<void> AddBooking({
    required String CustomerName,
    required int seatId,
    required int movieId,
  }) async {
    try {
      Isloading = true;
      notifyListeners();

      await Movicesservices.Add(
        CustomerName: CustomerName,
        seatId: seatId,
        movieId: movieId,
      );

      await GetMovices();
    } catch (e) {
      rethrow;

    }
      Isloading = false;
      notifyListeners();
  }
}
