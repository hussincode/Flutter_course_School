class LibModel {
  final int id;
  final String image;
  final num price;
  final String title;
  final String author;
  final String description;
  final num rate;

  LibModel({
    required this.id,
    required this.image,
    required this.price,
    required this.title,
    required this.author,
    required this.description,
    required this.rate,
  });

  factory LibModel.fromJson(Map<String, dynamic> json) {
    return LibModel(
      id: (json['id'] as num).toInt(),
      image: json['imageUrl'],
      price: json['price'] as num,
      title: json['title'],
      author: json['author'],
      description: json['description'],
      rate: json['rate'] as num,
    );
  }
}

class Libsmodel {
  final List<LibModel> libs;

  Libsmodel({required this.libs});

  factory Libsmodel.fromjson(List<dynamic> json) {
    final templist = json.map((e) {
      return LibModel.fromJson(e);
    }).toList();

    return Libsmodel(libs: templist);
  }
}
