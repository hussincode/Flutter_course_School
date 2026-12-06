import 'package:flutter/widgets.dart';
import 'package:libwithflutter/Pages/Home.dart';
import 'package:libwithflutter/Providers/Auth_Provider.dart';
import 'package:libwithflutter/Widgets/FormCustome.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final Emailcontroller = TextEditingController();
    final PasswordController = TextEditingController();
    final KeyForm = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("data")),
      body: Form(
        key: KeyForm,
        child: Column(
          children: [
            Formcustome(text: "Email", textEditingController: Emailcontroller),
            Formcustome(
              text: "Password",
              textEditingController: PasswordController,
            ),
            ElevatedButton(
              onPressed: () async {
                final result = await context.read<AuthProvider>();
                result.login(
                  email: Emailcontroller.text,
                  password: PasswordController.text,
                );
                // ScaffoldMessenger.of(context).showSnackBar(
                //   SnackBar(content: Text(result.authModel!.message)),
                // );
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Home()),
                );
              },
              child: Text("data"),
            ),
          ],
        ),
      ),
    );
  }
}
