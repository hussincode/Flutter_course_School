class Authmodel {
  final bool Status;
  final String Massage;
  Authmodel({required this.Massage, required this.Status});

  factory Authmodel.fromJson(Map<String, dynamic> json) {
    return Authmodel(
      Status: json['status'],
      Massage: json['message'],
    
    );
  }
}
