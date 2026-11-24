import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/Pages/HomeScreen.dart';
import 'package:todolist/Providers/ToDoProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => Todoprovider())],

      child: MaterialApp(debugShowCheckedModeBanner: false, home: Homescreen()),
    );
  }
}
