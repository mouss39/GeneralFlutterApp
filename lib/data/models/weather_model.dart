import '../../domain/entities/weather.dart';

class WeatherModel extends Weather {
  WeatherModel({
    required String city,
    required String country,
    required double temperature,
    required String conditionText,
    required String iconUrl,
  }) : super(
    city: city,
    country: country,
    temperature: temperature,
    conditionText: conditionText,
    iconUrl: iconUrl,
  );

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json['location']['name'],
      country: json['location']['country'],
      temperature: json['current']['temp_c'].toDouble(),
      conditionText: json['current']['condition']['text'],
      iconUrl: "https:${json['current']['condition']['icon']}",
    );
  }
}