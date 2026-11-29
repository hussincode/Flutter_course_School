import 'package:flutter/material.dart';
import 'package:ll/Models/AuthModel.dart';
import 'package:ll/Services/AuthService.dart';

class Authprovider extends ChangeNotifier {
  Authmodel? authmodel;
  Future<bool> UserLogin({
    required String email,
    required String password,
  }) async {
    final response = await Authservice.login(Email: email, Password: password);
    authmodel = response;
    return response.Status;
  }

  Future<bool> UserSignup({
    required String Name,
    required String Email,
    required String Phone,
    required String Password,
  }) async {
    final response = await Authservice.Signin(
      Name: Name,
      Email: Email,
      Phone: Phone,
      Password: Password,
    );
    authmodel = response;
    return response.Status;
  }
}
