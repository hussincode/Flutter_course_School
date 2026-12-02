import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:realweatherapp/Provider/Weather_Provider.dart';

class DataPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("data")),
      body: Consumer<WeatherProvider>(
        builder: (context, WeatherProvider, child) {
          return Center(
            child: Column(
              children: [
                Text(WeatherProvider.weatherModel!.name),
                Text(WeatherProvider.weatherModel!.temp.toString()),
                Text(WeatherProvider.weatherModel!.maxTemp.toString()),
                Image.network(WeatherProvider.weatherModel!.image),
              ],
            ),
          );
        },
      ),
    );
  }
}
