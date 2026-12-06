import 'package:er/Pages/HomePage.dart';
import 'package:er/Provider/Auth_Provider.dart';
import 'package:er/Widgets/FormCustome.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatefulWidget {
  const new({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("data")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Formcustome(text: "Email", textcon: emailController),
              Formcustome(text: "Password", textcon: passwordController),
              ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    final prov = context.read<AuthProvider>();
                    final result = await prov.Login(
                      email: emailController.text,
                      password: passwordController.text,
                    );
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(result.Message)));
                    if (result.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Homepage()),
                      );
                    }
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
