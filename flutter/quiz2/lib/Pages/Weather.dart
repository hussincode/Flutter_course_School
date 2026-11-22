import 'package:flutter/material.dart';

class Weather extends StatefulWidget {
  const new({super.key});

  @override
  State<Weather> createState() => _WeatherState();
}

class _WeatherState extends State<Weather> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Weather App"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.orange,
      ),
    );
  }
}
