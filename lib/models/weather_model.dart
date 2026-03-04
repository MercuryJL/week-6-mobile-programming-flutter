class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final int humidity;
  WeatherModel({ //Constructor to
    required this.cityName, // meron required para needed siya ilagay once we made a WeatherModel
    required this.temperature,
    required this.description,
    required this.humidity,
  });
  factory WeatherModel.fromJson(Map<String, dynamic> json){ // constructor na magcoconvert ng json data to WeatherModel
    return WeatherModel(
      cityName: json['name'],
      temperature: json['main']['temp'].toDouble(),
      description: json['weather'][0]['description'],
      humidity: json['main']['humidity'],
    );
  }

}