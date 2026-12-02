import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:realweatherapp/Pages/SearchPage.dart';
import 'package:realweatherapp/Provider/Weather_Provider.dart';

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
        ChangeNotifierProvider(create: (context) => WeatherProvider(),)
      ],
      child: MaterialApp(home: Searchpage()));
  }
}
