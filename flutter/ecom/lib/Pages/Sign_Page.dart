import 'package:ecom/Pages/Login_Page.dart';
import 'package:ecom/Services/Auth_Services.dart';
import 'package:ecom/Widget/FormCustome.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class SignPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SignPage> createState() => _SignPageState();
}

class _SignPageState extends State<SignPage> {
  final keyform = GlobalKey<FormState>();
  final NameControlelr = TextEditingController();
  final EmailController = TextEditingController();
  final PhoneController = TextEditingController();
  final PasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Sign up")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Form(
          key: keyform,
          child: Column(
            children: [
              Formcustome(FeildName: "Name", TextController: NameControlelr),
              Formcustome(FeildName: "Email", TextController: EmailController),
              Formcustome(FeildName: "Phone", TextController: PhoneController),
              Formcustome(
                FeildName: "Password",
                TextController: PasswordController,
              ),
              ElevatedButton(
                onPressed: () async {
                  if (keyform.currentState!.validate()) {
                    final result = await AuthServices.Reg(
                      email: EmailController.toString(),
                      name: NameControlelr.toString(),
                      phone: PhoneController.toString(),
                      password: PasswordController.toString(),
                    );
                    if (result.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    }
                  }
                },
                child: Text("Sign in"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
