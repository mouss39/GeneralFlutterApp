import 'package:flutter/material.dart';
import '../../domain/entities/weather.dart';
import '../../domain/usecases/get_weather_list.dart';
import '../widgets/weather_card.dart';
import '../cubit/weather_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WeatherListPage extends StatelessWidget {
  final GetWeatherList getWeatherListUseCase;
  final List<String> cities;

  const WeatherListPage({super.key, required this.getWeatherListUseCase, required this.cities});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WeatherCubit(getWeatherListUseCase)..fetchWeather(cities),
      child: Scaffold(
        appBar: AppBar(title: const Text("Weather List")),
        body: BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            if (state is WeatherLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is WeatherLoaded) {
              return ListView.builder(
                itemCount: state.weatherList.length,
                itemBuilder: (context, index) {
                  return WeatherCard(weather: state.weatherList[index]);
                },
              );
            } else if (state is WeatherError) {
              return Center(child: Text(state.message));
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}