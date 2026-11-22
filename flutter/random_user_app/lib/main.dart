import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:random_user_app/Pages/HomePage.dart';
import 'package:random_user_app/Providers/Provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => UsersProvider(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Homepage()),
    );
  }
}
