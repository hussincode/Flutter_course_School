import 'package:blog/Models/BlogModel.dart';
import 'package:blog/Services/BlogServices.dart';
import 'package:flutter/material.dart';

class NewsProvider extends ChangeNotifier {
  BlogModel? blogModel;
  bool isloading = false;

  Future<void> getArticles() async {

    blogModel = await Blogservices.getBolgs();

    notifyListeners();
  }
}
