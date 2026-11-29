import 'package:flutter/material.dart';
import 'package:todoapp/models/AuthModel.dart';
import 'package:todoapp/screens/Registration_Page.dart';
import 'package:todoapp/screens/tasks_screen.dart';
import 'package:todoapp/services/AuthServices.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final FromKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("login"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: FromKey,
            child: Column(
              children: [
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(92, 155, 39, 176),
                  radius: 60,
                  child: Icon(Icons.lock, size: 50),
                ),

                SizedBox(height: 20),

                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(label: Text("Email")),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Email";
                    }

                    return null;
                  },
                ),

                SizedBox(height: 20),

                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(label: Text("Password")),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter password";
                    }

                    return null;
                  },
                ),

                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (FromKey.currentState!.validate()) {
                      final result = await AuthServices.login(
                        email: emailController.text,
                        password: passwordController.text,
                      );
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(result.Massage)));

                      if (result.Status == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => TasksScreen()),
                        );
                      }
                    }
                  },
                  child: Text("Login"),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => RegistrationPage()),
                    );
                  },
                  child: const Text("Don't have an account? Register"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
