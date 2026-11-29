import 'package:material_ui/material_ui.dart';
import 'package:moon/Pages/Login_Page.dart';
import 'package:moon/Services/AuthServices.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final phoneController = TextEditingController();
    final nameController = TextEditingController();
    final FromKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Sign up"),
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
                  child: Icon(Icons.person_off_outlined, size: 50),
                ),

                SizedBox(height: 20),

                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(label: Text("Name")),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Name";
                    }

                    return null;
                  },
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: phoneController,
                  decoration: InputDecoration(label: Text("Phone")),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Phone";
                    }

                    return null;
                  },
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
                      final result = await AuthServices.reg(
                        email: emailController.text,
                        password: passwordController.text,
                        phone: phoneController.text,
                        name: nameController.text,
                      );
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(result.Massage)));

                      if (result.Status == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => LoginPage()),
                        );
                      }
                    }
                  },
                  child: Text("Sign up"),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => LoginPage()),
                    );
                  },
                  child: const Text("have an account? login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
