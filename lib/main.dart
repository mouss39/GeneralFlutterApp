import 'package:flutter/material.dart';
import '/data/datasources/weather_remote_data_source.dart';
import '/data/repositories/weather_repository_impl.dart';
import '/domain/usecases/get_weather_list.dart';
import '/presentation/pages/weather_list_page.dart';

void main() {
  const apiKey = 'f8568b3b62cb404fbad122426252310';
  final remoteDataSource = WeatherRemoteDataSourceImpl(apiKey);
  final repository = WeatherRepositoryImpl(remoteDataSource);
  final useCase = GetWeatherList(repository);

  runApp(MyApp(getWeatherUseCase: useCase));
}

class MyApp extends StatelessWidget {
  final GetWeatherList getWeatherUseCase;

  const MyApp({super.key, required this.getWeatherUseCase});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/weather': (context) => WeatherListPage(
          getWeatherListUseCase: getWeatherUseCase,
          cities: ['London', 'Berlin', 'Paris', 'New York'],
        ),
        // Add other pages/routes here
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My App Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/weather');
              },
              child: const Text("Go to Weather Feature"),
            ),
            // Add more buttons to navigate to other features
          ],
        ),
      ),
    );
  }
}