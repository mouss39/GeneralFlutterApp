import '../entities/weather.dart';
import '../repositories/weather_repository.dart';

class GetWeatherList {
  final WeatherRepository repository;

  GetWeatherList(this.repository);

  Future<List<Weather>> call(List<String> cities) async {
    return await repository.getWeatherList(cities);
  }
}