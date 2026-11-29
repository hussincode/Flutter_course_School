import 'package:flutter/material.dart';

class Custometextform extends StatelessWidget {
  TextEditingController controller;
  String text;
  bool ob;
  IconData prefixincon;
  IconData suffixIcon;
  Custometextform({
    super.key,
    required this.controller,
    required this.prefixincon,
    required this.suffixIcon,
    required this.text,
    this.ob = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Plese fill it";
        }
        if (text == "Name" && value.length < 3) {
          return "Name must be at least 3 characters";
        }
        if (text == "Email" && !value.contains("@gmail.com")) {
          return "Enter a valid Email";
        } else if (text == "Password" && value.length < 8) {
          return "Password must be more than 8 characters";
        }
        return null;
      },

      obscureText: ob,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        labelText: text,
        prefixIcon: Icon(prefixincon),
        suffixIcon: Icon(suffixIcon),
      ),
    );
  }
}

// TextFormField(
//                 controller: EmailController,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {}
//                 },
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   label: Text("Eamil"),
//                   prefix: Icon(Icons.email),
//                   suffix: Icon(Icons.email),
//                 ),
//               ),
