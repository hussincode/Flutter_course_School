import 'package:ecom/Pages/Login_Page.dart';
import 'package:ecom/Provider/Auth_Provider.dart';
import 'package:ecom/Provider/Product_Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider(),),
        ChangeNotifierProvider(create: (context) => ProductProvider()..Get(),),
      ],
      child: MaterialApp(
       
        home: LoginPage(),
      ),
    );
  }
}
