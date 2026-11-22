class RegisterModel {
  final bool Status;
  final String Massage;

  RegisterModel({required this.Status, required this.Massage});
  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(Status: json["status"], Massage: json["message"]);
  }
}
