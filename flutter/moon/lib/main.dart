import 'package:material_ui/material_ui.dart';
import 'package:moon/Pages/HomeScreen.dart';
import 'package:moon/Providers/Product_Provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => ProductProvider()..getProducts(),
          ),
        ],
        child: const Homescreen(),
      ),
    );
  }
}
