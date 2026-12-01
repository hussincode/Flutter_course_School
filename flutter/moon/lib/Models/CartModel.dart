class Cartmodel {
  String message;
  bool status;
  List<dynamic>? data;

  Cartmodel({this.data,required this.status,required this.message});

  factory Cartmodel.fromJson(Map<String,dynamic> json){
    return Cartmodel(data: json['data'], status: json['status'], message: json['message']);
  }
}