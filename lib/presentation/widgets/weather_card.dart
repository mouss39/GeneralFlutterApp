import 'package:flutter/material.dart';
import '../../domain/entities/weather.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      elevation: 4,
      child: ListTile(
        leading: Image.network(weather.iconUrl, width: 50),
        title: Text("${weather.city}, ${weather.country}"),
        subtitle: Text(weather.conditionText),
        trailing: Text("${weather.temperature.toStringAsFixed(1)}°C"),
      ),
    );
  }
}