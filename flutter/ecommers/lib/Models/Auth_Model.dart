class AuthModel {
  bool Status;
  String Massage;
  AuthModel({required this.Massage, required this.Status});
  factory AuthModel.fromJson(Map<String, dynamic> Json) {
    return AuthModel(Massage: Json['status'], Status: Json['message']);
  }
}
