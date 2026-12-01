import 'package:dio/dio.dart';
import 'package:newswithfilter/Models/News_Model.dart';

class NewsService {
  static Dio _dio = Dio();
  static Future<NewsModel> GetByCategory(String category) async {
    try {
      Response response = await _dio.get(
        'https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=65f7f556ec76449fa7dc7c0069f040ca',
      );
      if (response.statusCode == 200) {
        return NewsModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      throw Exception('Failed to load news: $e');
    }
  }
}
