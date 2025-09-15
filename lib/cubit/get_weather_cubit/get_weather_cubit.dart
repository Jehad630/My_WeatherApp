import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:my_weatherapp/cubit/get_weather_cubit/get_weather_state.dart';
import 'package:my_weatherapp/model/weather_model.dart';
import 'package:my_weatherapp/services/weather_services.dart';

class GetWeatherCubit extends Cubit<GetWeatherState> {
  GetWeatherCubit() : super(WeatherinitialState());

  getweather({required String CityName}) async {
    try {
      emit(WeatherLoading());
      WeatherModel weatherModel = await WeatherServices(
        Dio(),
      ).getCurrentWeather(CityName: CityName);
      emit(WeatherLoadedState(weatherModel));
    } catch (e) {
      emit(WeatherFaliureState(e.toString()));
    }
  }
}
