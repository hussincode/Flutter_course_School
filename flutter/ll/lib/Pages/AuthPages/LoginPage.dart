import 'package:flutter/material.dart';
import 'package:ll/Pages/AuthPages/signinPage.dart';
import 'package:ll/Pages/LibPages/LibHomePage.dart';
import 'package:ll/Providers/AuthProvider.dart';
import 'package:ll/Widgets/CustomeTextForm.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final EmailController = TextEditingController();
  final PasswordController = TextEditingController();
  final FormKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final providerModel = context.read<Authprovider>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Login"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Form(
          key: FormKey,
          child: Column(
            children: [
              Text("Login"),
              Custometextform(
                controller: EmailController,
                prefixincon: Icons.email,
                suffixIcon: Icons.email,
                text: "Email",
              ),
              Custometextform(
                controller: PasswordController,
                prefixincon: Icons.lock,
                suffixIcon: Icons.lock,
                text: "Password",
              ),
              ElevatedButton(
                onPressed: () async {
                  if (FormKey.currentState!.validate()) {
                    final success = await providerModel.UserLogin(
                      email: EmailController.text,
                      password: PasswordController.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          providerModel.authmodel?.Message ?? "plese try agin",
                        ),
                        backgroundColor: success ? Colors.green : Colors.red,
                      ),
                    );
                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Libhomepage()),
                      );
                    }
                  }
                },
                child: Text("Login"),
              ),

              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Signinpage()),
                ),
                child: Text("Do not have acount!!"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
