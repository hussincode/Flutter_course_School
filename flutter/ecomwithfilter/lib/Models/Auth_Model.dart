import 'dart:ffi';

class AuthModel {
  bool status;
  String Message;
  AuthModel({required this.Message, required this.status});
  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(Message: json['message'], status: json['status']);
  }
}
