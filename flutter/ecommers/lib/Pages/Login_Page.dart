import 'package:ecommers/Pages/HomeScreen.dart';
import 'package:ecommers/Providers/Auth_Provider.dart';
import 'package:ecommers/Services/Auth_Service.dart';
import 'package:ecommers/Widgets/FormCustome.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController EmailController = TextEditingController();
  TextEditingController PasswordController = TextEditingController();
  final keyform = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Login")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Form(
          key: keyform,
          child: Column(
            children: [
              Formcustome(TextController: EmailController, Textname: "Email"),
              Formcustome(
                TextController: PasswordController,
                Textname: "password",
              ),
              ElevatedButton(
                onPressed: () async {
                  if (keyform.currentState!.validate()) {
                    final result = await AuthService.Login(
                      Email: EmailController.toString(),
                      password: PasswordController.toString(),
                    );
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(result.Massage)));
                    if (result.Status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Homescreen()),
                      );
                    }
                  }
                },
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
