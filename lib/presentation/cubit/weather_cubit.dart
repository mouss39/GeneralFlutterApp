import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/weather.dart';
import '../../domain/usecases/get_weather_list.dart';

abstract class WeatherState {}
class WeatherInitial extends WeatherState {}
class WeatherLoading extends WeatherState {}
class WeatherLoaded extends WeatherState {
  final List<Weather> weatherList;
  WeatherLoaded(this.weatherList);
}
class WeatherError extends WeatherState {
  final String message;
  WeatherError(this.message);
}

class WeatherCubit extends Cubit<WeatherState> {
  final GetWeatherList getWeatherList;

  WeatherCubit(this.getWeatherList) : super(WeatherInitial());

  void fetchWeather(List<String> cities) async {
    emit(WeatherLoading());
    try {
      final list = await getWeatherList(cities);
      emit(WeatherLoaded(list));
    } catch (e) {
      emit(WeatherError(e.toString()));
    }
  }
}