class WeatherModel {
  final String name;
  final String image;
  final String weatherconditionName;
  final DateTime lastUpdate;
  final double temp;
  final double maxTemp;
  final double minTemp;

  WeatherModel({
    required this.image,
    required this.lastUpdate,
    required this.maxTemp,
    required this.minTemp,
    required this.name,
    required this.temp,
    required this.weatherconditionName,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      image: json['current']['condition']['icon'],
      lastUpdate: DateTime.parse(json['current']['last_updated']),
      maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      name: json['location']['name'],
      temp: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      weatherconditionName:
          json['forecast']['forecastday'][0]['day']['condition']['text'],
    );
  }
}
