
class WeatherModel {
  final String cityName;
  final String date;
  final String? Image;
  final double temp;
  final double MaxTemp;
  final double MinTemp;
  final String WeatherConditon;
  final double FeelsLike;
  final double? humidity;
  final double windspeed;
  final double uvindex;
  final String sunrise;
  final String sunset;
   final String description;
  

  WeatherModel({
    required this.cityName,
    required this.date,
    this.Image,
    required this.temp,
    required this.MaxTemp,
    required this.MinTemp,
    required this.WeatherConditon,
    required this.FeelsLike,
    required this.humidity,
    required this.windspeed,
    required this.uvindex,
    required this.sunrise,
    required this.sunset,
    required this.description,
  });

  factory WeatherModel.fromJson(json) {
    return WeatherModel(
      cityName: json['address'],
      date: json['days'][0]['datetime'],
      temp: json['days'][0]['temp'],
      MaxTemp: json['days'][0]['tempmax'],
      MinTemp: json['days'][0]['tempmin'],
      WeatherConditon: json['days'][0]['hours'][0]['conditions'],
      FeelsLike: json['days'][0]['hours'][0]['feelslike'],
      Image: json['days'][0]['hours'][0]['icon'],
      humidity: json['days'][0]['humidity'],
      windspeed: json['days'][0]['windspeed'],
      uvindex: json['days'][0]['uvindex'],
      sunrise: json['days'][0]['sunrise'],
      sunset: json['days'][0]['sunset'],
      description: json['days'][0]['description'],
      
    );
  }
}
