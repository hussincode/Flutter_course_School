import 'package:flutter/material.dart';
import 'package:newswithfilter/Models/News_Model.dart';
import 'package:newswithfilter/Services/News_Service.dart';

class NewsProvider extends ChangeNotifier {
  NewsModel? newsModel;
  Future<void> fetchCategoty(String category) async{
    try{
      newsModel = await NewsService.GetByCategory(  
        category,
      );
      notifyListeners();
    }catch(e){
      print('Error fetching news: $e');
    }
  }
}
