class Authmodel {
  final bool Status;
  final String Massage;
  final Map<String, dynamic> Data;
  Authmodel({required this.Massage, required this.Status, required this.Data});

  factory Authmodel.fromJson(Map<String, dynamic> json) {
    return Authmodel(
      Status: json['status'],
      Massage: json['message'],
      Data: json['data']['token'],
    );
  }
}
