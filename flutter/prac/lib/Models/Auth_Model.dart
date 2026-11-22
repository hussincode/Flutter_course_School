class AuthModel {
  final String Status;
  final String Massage;
  AuthModel({required this.Status, required this.Massage});

  factory AuthModel.FromJson(Map<String, dynamic> Json){
    return AuthModel(Status: Json['status'], Massage: Massage)
  }
}
