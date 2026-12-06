import 'package:libwithflutter/Pages/Home.dart';
import 'package:libwithflutter/Pages/Login_Page.dart';
import 'package:libwithflutter/Providers/Auth_Provider.dart';
import 'package:libwithflutter/Providers/Lib_Provider.dart';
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
        ChangeNotifierProvider(create: (context) => LibProvider()),
      ],
      child: MaterialApp(home: LoginPage()),
    );
  }
}
