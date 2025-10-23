import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<List<WeatherModel>> getWeatherList(List<String> cities);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final String apiKey;

  WeatherRemoteDataSourceImpl(this.apiKey);

  @override
  Future<List<WeatherModel>> getWeatherList(List<String> cities) async {
    final futures = cities.map((city) async {
      final response = await http.get(
        Uri.parse('http://api.weatherapi.com/v1/current.json?key=$apiKey&q=$city'),
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load weather for $city');
      }
    }).toList();

    return await Future.wait(futures);
  }
}