import 'package:flutter/material.dart';
import 'package:ll/Pages/AuthPages/LoginPage.dart';
import 'package:ll/Providers/AuthProvider.dart';
import 'package:ll/Widgets/CustomeTextForm.dart';
import 'package:provider/provider.dart';

class Signinpage extends StatefulWidget {
  const Signinpage({super.key});

  @override
  State<Signinpage> createState() => _SigninpageState();
}

class _SigninpageState extends State<Signinpage> {
  final FormKey = GlobalKey<FormState>();
  final EmailController = TextEditingController();
  final PasswordController = TextEditingController();
  final PhoneController = TextEditingController();
  final NameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ProviderModel = context.read<Authprovider>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Sign in"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: FormKey,
          child: Column(
            children: [
              Custometextform(
                controller: NameController,
                prefixincon: Icons.person,
                suffixIcon: Icons.person,
                text: "Name",
              ),
              Custometextform(
                controller: EmailController,
                prefixincon: Icons.email,
                suffixIcon: Icons.email,
                text: "Email",
              ),
              Custometextform(
                controller: PhoneController,
                prefixincon: Icons.phone,
                suffixIcon: Icons.phone,
                text: "Phone",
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
                    final Succus = await ProviderModel.UserSignup(
                      Name: NameController.text,
                      Email: EmailController.text,
                      Phone: PhoneController.text,
                      Password: PasswordController.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          ProviderModel.authmodel?.Message ?? "Succus",
                        ),
                        backgroundColor: Succus ? Colors.green : Colors.red,
                      ),
                    );
                    if (Succus) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Loginpage()),
                      );
                    }
                  }
                },
                child: Text("Sign up"),
              ),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Loginpage()),
                ),
                child: Text("Have Acount??"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
