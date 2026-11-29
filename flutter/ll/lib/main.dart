import 'package:flutter/material.dart';
import 'package:ll/Pages/AuthPages/LoginPage.dart';
import 'package:ll/Providers/AuthProvider.dart';
import 'package:ll/Providers/Lib.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Authprovider()),
        ChangeNotifierProvider(create: (context) => Lib()),
      ],
      child: MaterialApp(home: Loginpage()),
    );
  }
}
