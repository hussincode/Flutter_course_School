import 'package:er/Pages/Loginpage.dart';
import 'package:er/Provider/Auth_Provider.dart';
import 'package:er/Provider/Cart_Provider.dart';
import 'package:er/Provider/Product_proveder.dart';
import 'package:material_ui/material_ui.dart';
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
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProveder()..Get()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(home: Loginpage()),
    );
  }
}
