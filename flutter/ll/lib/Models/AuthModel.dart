class Authmodel {
  bool Status;
  String Message;
  Authmodel({required this.Message, required this.Status});
  factory Authmodel.fromJson(Map<String, dynamic> Json) {
    return Authmodel(Message: Json['message'], Status: Json['statusCode']);
  }
}
