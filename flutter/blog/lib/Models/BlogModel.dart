class BlogModel {
  final List articles;

  BlogModel({required this.articles});

  factory BlogModel.fromJson(Map<String, dynamic> json) {
    return BlogModel(
      articles: json['articles'],
    );
  }
}