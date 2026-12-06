import 'package:ecom/Pages/HomePage.dart';
import 'package:ecom/Pages/Sign_Page.dart';
import 'package:ecom/Services/Auth_Services.dart';
import 'package:ecom/Widget/FormCustome.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final EmailController = TextEditingController();
  final Passwordcontroller = TextEditingController();
  final KeyForm = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Login")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Form(
          key: KeyForm,
          child: Column(
            children: [
              Formcustome(FeildName: "Email", TextController: EmailController),
              Formcustome(
                FeildName: "Password",
                TextController: Passwordcontroller,
              ),
              ElevatedButton(
                onPressed: () async {
                  if (KeyForm.currentState!.validate()) {
                    final result = await AuthServices.Login(
                      email: EmailController.text,
                      password: Passwordcontroller.text,
                    );
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(result.message)));
                    if (result.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Homepage()),
                      );
                    }
                  }
                },
                child: Text("Login"),
              ),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignPage()),
                ),
                child: Text("Do not have account!!"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
