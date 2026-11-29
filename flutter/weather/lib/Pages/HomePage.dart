import 'package:flutter/material.dart';
import 'package:weather/Pages/Reg.dart';
import 'package:weather/Pages/WeatherPage.dart';
import 'package:weather/Services/Auth_Services.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final FormKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Weather App"),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: FormKey,
            child: Column(
              children: [
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(86, 155, 39, 176),
                  foregroundColor: Colors.white,
                  radius: 60,
                  child: Icon(Icons.lock, size: 50),
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Enter your email",
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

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
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    label: Text("Password"),
                    hint: Text("Enter Passworld"),
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (FormKey.currentState!.validate()) {
                      final result = await AuthServices.login(
                        Email: emailController.text,
                        Password: passwordController.text,
                      );
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(result.Massage)));
                      if (result.Status == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Weatherpage(),
                          ),
                        );
                      }
                    }
                  },
                  child: Text("Login"),
                ),

                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegPage()),
                  ),
                  child: Text("Do not have acount Sign in"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
