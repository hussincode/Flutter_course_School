import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:realweatherapp/Models/Weather_Model.dart';
import 'package:realweatherapp/Pages/Data_Page.dart';
import 'package:realweatherapp/Provider/Weather_Provider.dart';

class Searchpage extends StatefulWidget {
  const new({super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  String Cname = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Weather App")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Center(
          child: Consumer<WeatherProvider>(
            builder: (context, weatherprovider, child) {
              return Column(
                children: [
                  TextField(
                    onChanged: (value) {
                      Cname = value;
                    },
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      await weatherprovider.GetData(Cname: Cname);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => DataPage()),
                      );
                    },
                    child: Text("Search"),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
