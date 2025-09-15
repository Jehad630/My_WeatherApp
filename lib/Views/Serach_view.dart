import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_weatherapp/Views/Weather_view.dart';
import 'package:my_weatherapp/cubit/get_weather_cubit/get_weather_cubit.dart';

class SerachView extends StatelessWidget {
  const SerachView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0f0e17),

      appBar: AppBar(
        title: Text(
          "Serach 🔍",
          style: GoogleFonts.poppins(textStyle: TextStyle(color: Colors.white)),
        ),
        backgroundColor: Color(0xffff8906),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Text(
            " Lets see, \n How the Weather today.",
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 28,
                color: Colors.white,
                fontFamily: "Poppins",
              ),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: TextField(
              onSubmitted: (value) async {
                var getWeatherCubit = BlocProvider.of<GetWeatherCubit>(context);
                getWeatherCubit.getweather(CityName: value);
                Navigator.of(context).push(
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        WeatherView(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                  ),
                );
              },
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 20.0,
                  horizontal: 20.0,
                ),
                suffixIcon: const Icon(
                  Icons.search,
                  color: Colors.white,
                  size: 28,
                ),
                hintText: "Enter City Name",
                hintStyle: GoogleFonts.poppins(
                        textStyle:TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 16,
                ),),
                labelText: "Search City",
                labelStyle:  GoogleFonts.poppins(
                        textStyle:TextStyle(color: Colors.white, fontSize: 18),),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                  borderSide: const BorderSide(
                    color: Colors.blueAccent,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                  borderSide: const BorderSide(
                    color: Color(0xffff8906),
                    width: 2,
                  ),
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
