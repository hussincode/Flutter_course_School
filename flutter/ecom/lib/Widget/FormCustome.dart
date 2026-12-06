import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class Formcustome extends StatelessWidget {
  TextEditingController TextController;
  String FeildName;
  Formcustome({
    required this.FeildName,
    required this.TextController,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: TextController,
      decoration: InputDecoration(
        label: Text(FeildName),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "field requerd";
        } else if (FeildName == "Name" && FeildName.length < 3) {
          return " Must be 3";
        }
        return null;
      },
    );
  }
}
