import 'package:blog/Pages/BlogScreen.dart';
import 'package:blog/Services/AuthService.dart';
import 'package:flutter/material.dart';

class RegestrationScreen extends StatelessWidget {
  const RegestrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final phoneController = TextEditingController();
    final nameController = TextEditingController();
    final FormKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: FormKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Plese enter name";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Eamil'),
                validator: (value){
                   if (value == null || value.isEmpty) {
                    return "Plese enter Eamil";
                  }
                  return null;
                },
              ),
                            const SizedBox(height: 16),
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Plese enter Password";
                  }
                  return null;
                },
              ),
                            const SizedBox(height: 16),


              TextFormField(
                controller: phoneController,
                decoration: const InputDecoration(labelText: 'Phone'),
                validator: (value){
                   if (value == null || value.isEmpty) {
                    return "Plese enter Phone";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () async {
                  final result = await AuthService().registration(
                    email: emailController.text,
                    password: passwordController.text,
                    phone: phoneController.text,
                    name: nameController.text,l

                  );

                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(result.Massage)));

                  if (result.Status == true) {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>  Blogscreen()));
                  }
                },
                child: const Text('Sign In'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
