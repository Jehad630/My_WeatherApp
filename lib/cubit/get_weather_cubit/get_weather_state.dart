import 'package:my_weatherapp/model/weather_model.dart';

class GetWeatherState {}

class WeatherinitialState extends GetWeatherState {}
class WeatherLoading extends GetWeatherState {}
class WeatherLoadedState extends GetWeatherState {
  final WeatherModel weatherModel;
  WeatherLoadedState(this.weatherModel);
}

class WeatherFaliureState extends GetWeatherState {
  final String errorMessage;
  WeatherFaliureState(this.errorMessage);
}
