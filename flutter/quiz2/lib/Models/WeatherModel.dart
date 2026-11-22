
class Weathermodel {
   List<dynamic> Country;
   Weathermodel({required this.Country});
  factory Weathermodel.fromJson(Map<String, dynamic> json) {
    return Weathermodel(Country: json["country"]);
  }
}
