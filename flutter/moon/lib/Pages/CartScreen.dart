import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Cartscreen extends StatefulWidget {
  const new({super.key});

  @override
  State<Cartscreen> createState() => _CartscreenState();
}

class _CartscreenState extends State<Cartscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Cart"),
      ),
      body: Padding(padding: EdgeInsetsGeometry.all(16),
      child: ,),
    );
  }
}
