import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
//import 'package:my_weatherapp/Views/home_view.dart';
import 'package:my_weatherapp/Views/splashScreen_view.dart';
import 'package:my_weatherapp/cubit/get_weather_cubit/get_weather_cubit.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: SplashscreenView()),
    );
  }
}
