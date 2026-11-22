import 'package:blog/Models/BlogModel.dart';
import 'package:dio/dio.dart';

class Blogservices {
  static Dio dio = Dio();

  static Future<BlogModel> getBolgs() async {
    Response RS = await dio.get(
      "https://newsapi.org/v2/top-headlines?sources=techcrunch&apikey=a410b1724f84452c8df8a810efe34642",
    
    );
    return BlogModel.fromJson(RS.data);
  }
}
