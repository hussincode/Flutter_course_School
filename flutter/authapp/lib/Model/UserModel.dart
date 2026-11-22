class Usermodel {
  final String status;
  final String massage;
  

  Usermodel({required this.status, required this.massage});

  factory Usermodel.fromJson(Map<String, dynamic> json){
    return Usermodel(status: json["status"], massage: json["massage"]);
  }
}
