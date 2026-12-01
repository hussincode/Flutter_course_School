import 'package:flutter/material.dart';
import 'package:moon/Pages/Login_Page.dart';
import 'package:moon/Providers/AuthProvider.dart';
import 'package:moon/Providers/Cart_Provider.dart';
import 'package:moon/Providers/Product_Provider.dart';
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
        ChangeNotifierProvider(
          create: (context) => ProductProvider()..getProducts(),
        ),
        ChangeNotifierProvider(create: (context) => Authprovider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:  LoginPage(),
      ),
    );
  }
}
