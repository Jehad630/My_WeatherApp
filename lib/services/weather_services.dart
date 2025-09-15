import 'package:dio/dio.dart';
import 'package:my_weatherapp/model/weather_model.dart';

class WeatherServices {
  final Dio dio;
  final String baseUrl = "https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline";

  final String ApiKey = "BQ53C3EPNMQNRGLMJ4YHPQ2WJ";

  WeatherServices(this.dio);

  Future<WeatherModel> getCurrentWeather({required String CityName}) async {
    try {
      // to connect the api  to the  dio libary
      Response response = await dio.get(
        '$baseUrl/$CityName/next7days?unitGroup=metric&key=$ApiKey&contentType=json#',
      );
      

      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errorMessage =
          e.response?.data['error']['message'] ??
          "oops there was an error , try agian later1 ";
      throw Exception(errorMessage);
    } catch (e) {
      print("oops there was an error , try agian later2 :$e");
      throw Exception("oops there was an error , try agian later2 :$e");
    }
  }
}
