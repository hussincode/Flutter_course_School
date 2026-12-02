import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Formcustome extends StatelessWidget {
  TextEditingController TextController;
  String Textname;
  Formcustome({
    super.key,
    required this.TextController,
    required this.Textname,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: TextController,
      decoration: InputDecoration(
        label: Text(Textname),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter Data";
        } else if (TextController.toString() == "Name" &&
            TextController.toString().length > 3) {
          return "Name Must be 3";
        }
      },
    );
  }
}
