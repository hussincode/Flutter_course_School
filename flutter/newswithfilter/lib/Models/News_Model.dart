class NewsModel {
  String status;
  List<dynamic> Data;
  NewsModel({required this.status, required this.Data});
  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      status: json['status'],
      Data: json['articles'],
    );
  }
}
