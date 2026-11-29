class Libmodel {
  List<dynamic> Lib;
  Libmodel({required this.Lib});
  factory Libmodel.fromJson(List<dynamic> Json) {
    return Libmodel(Lib: Json);
  }
}
