import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_weatherapp/Views/Serach_view.dart';

class Home_View extends StatelessWidget {
  const Home_View({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xff0f0e17),
      body: Padding(
        padding: const EdgeInsets.only(top: 200),
        child: Center(
     
          child: Column(
            children: [
              Image.asset(
                "assets/frame_0000-removebg-preview.png",
                height: 220,
                width: 220,
                
              ),
              SizedBox(height: 20,),
              Text(
                "Weathery App",
                style: GoogleFonts.poppins(
                        textStyle:TextStyle(fontSize: 48, color: Colors.white),),
              ),
              Text(
                "Welcome",
                style: GoogleFonts.poppins(
                        textStyle:TextStyle(fontSize: 32, color: Colors.blueGrey),),
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        SerachView(),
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
                icon: Icon(
                  Icons.arrow_circle_right_sharp,
                  size: 80,
                  color: Color(0xffff8906),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
