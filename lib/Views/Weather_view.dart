import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_weatherapp/cubit/get_weather_cubit/get_weather_cubit.dart';
import 'package:my_weatherapp/cubit/get_weather_cubit/get_weather_state.dart';
import 'package:lottie/lottie.dart';
import 'package:my_weatherapp/widget/info_widget.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0f0e17),

      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.search),
            color: Colors.black,
            iconSize: 30,
          ),
        ],
        title: Text(
          "Weather State",
          style: GoogleFonts.poppins(textStyle: TextStyle()),
        ),
        backgroundColor: Color(0xffff8906),
      ),
      body: BlocBuilder<GetWeatherCubit, GetWeatherState>(
        builder: (context, state) {
          if (state is WeatherinitialState) {
          } else if (state is WeatherLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Color(0xffff8906)),
                  SizedBox(height: 16),
                  Text(
                    "Loading...",
                    style:GoogleFonts.poppins(
                        textStyle: TextStyle(color: Colors.blueAccent),),
                  ),
                ],
              ),
            );
          } else if (state is WeatherLoadedState) {
            return ListView(
              scrollDirection: Axis.vertical,
              children: [
                Column(
                  children: [
                    Text(
                      "${state.weatherModel.cityName.toUpperCase()}",
                      style: GoogleFonts.poppins(
                        textStyle:TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      "${state.weatherModel.temp.round()}°C",
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      child: getWeatherEmoji(
                        state.weatherModel.WeatherConditon,
                      ),
                    ),
                    Text(
                      state.weatherModel.WeatherConditon,
                      style: GoogleFonts.poppins(
                        textStyle:TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w500,),
                      ),
                    ),
                    Text(
                      state.weatherModel.date.replaceAll("-", "/"),
                      style:GoogleFonts.poppins(
                        textStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w500,),
                      ),
                    ),
                    Text(
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      " ${state.weatherModel.description}",
                      style: GoogleFonts.poppins(
                        textStyle:TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,),
                      ),
                    ),
                    SizedBox(height: 10),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InfoWidget(
                          color: Colors.white,
                          fontSize: 20,
                          text: "Max: ${state.weatherModel.MaxTemp.round()}°C",
                        ),
                        SizedBox(width: 50),
                        InfoWidget(
                          color: Colors.white,
                          text: "Min: ${state.weatherModel.MinTemp.round()}°C",
                          fontSize: 20,
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InfoWidget(
                          color: Colors.white,
                          fontSize: 20,
                          text: "FeelsLike: ${state.weatherModel.FeelsLike}°C",
                        ),
                        SizedBox(width: 50),
                        InfoWidget(
                          color: Colors.white,
                          text: "humidity: ${state.weatherModel.humidity}%",
                          fontSize: 20,
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InfoWidget(
                          color: Colors.white,
                          fontSize: 20,
                          text:
                              "windspeed: ${state.weatherModel.windspeed} km/h",
                        ),
                        SizedBox(width: 50),
                        InfoWidget(
                          color: Colors.white,
                          text: "uvindex: ${state.weatherModel.uvindex}",
                          fontSize: 20,
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InfoWidget(
                          color: Colors.white,
                          fontSize: 20,
                          text: "sunrise: ${state.weatherModel.sunrise}",
                        ),
                        SizedBox(width: 50),
                        InfoWidget(
                          color: Colors.white,
                          text: "sunset: ${state.weatherModel.sunset}",
                          fontSize: 20,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            );
          } else if (state is WeatherFaliureState) {
            return Text(
              state.errorMessage,
              style: TextStyle(color: Colors.red),
            );
          }
          return Container();
        },
      ),
    );
  }
}

Widget getWeatherEmoji(String weatherMain) {
  switch (weatherMain.toLowerCase()) {
    case "clear":
      return Lottie.asset('assets/wetaher_condition/Weather-sunny.json');
    case "partially cloudy":
      return Lottie.asset(
        'assets/wetaher_condition/Weather-partly cloudy.json',
      );
    case "cloudy":
      return Lottie.asset('assets/wetaher_condition/Weather-windy.json');
    case "Rain":
      return Lottie.asset('assets/wetaher_condition/Weather-storm.json');
    case "thunder rain" || "thunder showers day" || "Partially cloudy":
      return Lottie.asset('assets/wetaher_condition/Weather-storm.json');
    case "thunderstorm":
      return Lottie.asset('assets/wetaher_condition/Weather-storm.json');
    case "snow":
      return Lottie.asset('assets/wetaher_condition/Weather-snow.json');
    case "mist" || "fog" || "haze":
      return Lottie.asset('assets/wetaher_condition/Weather-mist.json');
    default:
      return Lottie.asset('assets/wetaher_condition/Weather-sunny.json');
  }
}
