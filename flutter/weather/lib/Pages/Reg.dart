import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weather/Pages/HomePage.dart';
import 'package:weather/Services/Auth_Services.dart';

class RegPage extends StatefulWidget {
  const RegPage({super.key});

  @override
  State<RegPage> createState() => _RegPageState();
}

class _RegPageState extends State<RegPage> {
  final NameController = TextEditingController();
  final PhoneController = TextEditingController();
  final emailController = TextEditingController();
  final PasswordController = TextEditingController();
  bool PasswordHiden = true;
  @override
  Widget build(BuildContext context) {
    final FormKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Sign up"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Center(
          child: Form(
            key: FormKey,
            child: Column(
              children: [
                CircleAvatar(
                  child: Icon(Icons.lock, size: 50),
                  radius: 60,
                  backgroundColor: Colors.purple,
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: NameController,
                  decoration: InputDecoration(
                    label: Text("Name"),
                    hint: Text("Enter Your name"),
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: PhoneController,
                  decoration: InputDecoration(
                    label: Text("Phone"),
                    hint: Text("Enter Your Phone"),
                    prefixIcon: Icon(Icons.phone),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    label: Text("Email"),
                    hint: Text("Enter Your Email"),
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: PasswordController,
                  obscureText: PasswordHiden,
                  decoration: InputDecoration(
                    label: Text("Password"),
                    hint: Text("Enter Your Password"),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        PasswordHiden ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () => setState(() {
                        PasswordHiden = !PasswordHiden;
                      }),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    if (FormKey.currentState!.validate()) {
                      final Result = await AuthServices.reg(
                        Name: NameController.text,
                        Email: emailController.text,
                        Phone: PhoneController.text,
                        Password: PasswordController.text,
                      );
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(Result.Massage)));
                      if (Result.Status == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Homepage()),
                        );
                      }
                    }
                  },
                  child: Text("Sign in"),
                ),

                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Homepage()),
                  ),
                  child: Text("Have Account!"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
