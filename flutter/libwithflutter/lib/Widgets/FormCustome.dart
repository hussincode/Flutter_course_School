import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Formcustome extends StatelessWidget {
  TextEditingController textEditingController;
  String text;
  Formcustome({
    required this.text,
    required this.textEditingController,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textEditingController,
      decoration: InputDecoration(
        label: Text(text),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}
