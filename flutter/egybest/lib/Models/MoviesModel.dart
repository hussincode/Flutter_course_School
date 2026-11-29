class Moviesmodel {
  bool Status;
  String Message;
  List<dynamic> movices;

  Moviesmodel({required this.Message, required this.Status, required this.movices});
  factory Moviesmodel.fromJson(Map<String, dynamic> Json) {
    return Moviesmodel(Message: Json['message'], Status: Json['status'], movices: Json['data']);
  }
}
