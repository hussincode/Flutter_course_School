import 'package:material_ui/material_ui.dart';

class Formcustome extends StatelessWidget {
  TextEditingController textcon;
  String text;
  Formcustome({required this.text, required this.textcon, super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textcon,
      decoration: InputDecoration(
        label: Text(text),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
