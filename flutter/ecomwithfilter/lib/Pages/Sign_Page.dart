import 'package:ecomwithfilter/Provider/Auth_Provider.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SignPage extends StatelessWidget {
  SignPage({super.key});

  final EmailController = TextEditingController();

  final PasswordController = TextEditingController();

  final NameController = TextEditingController();

  final PhoneController = TextEditingController();

  final keyform = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("data")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Form(
          key: keyform,
          child: Column(
            children: [
              TextFormField(
                controller: EmailController,
                decoration: InputDecoration(
                  labelText: "text",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              TextFormField(
                controller: PasswordController,
                decoration: InputDecoration(
                  labelText: "text",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              TextFormField(
                controller: NameController,
                decoration: InputDecoration(
                  labelText: "text",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              TextFormField(
                controller: PhoneController,
                decoration: InputDecoration(
                  labelText: "text",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (keyform.currentState!.validate()) {
                    final result = await AuthProvider().Reg(
                      name: NameController.text,
                      email: EmailController.text,
                      password: PasswordController.text,
                      phone: PhoneController.text,
                    );
                  }
                },
                child: Text("data"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
