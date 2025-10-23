import '../entities/weather.dart';

abstract class WeatherRepository {
  Future<List<Weather>> getWeatherList(List<String> cities);
}