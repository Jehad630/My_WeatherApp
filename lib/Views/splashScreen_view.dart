import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_weatherapp/Views/home_view.dart';

class SplashscreenView extends StatefulWidget {
  const SplashscreenView({super.key});

  @override
  State<SplashscreenView> createState() => _SplashscreenViewState();
}

class _SplashscreenViewState extends State<SplashscreenView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Home_View()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0f0e17),
      body: Center(
        child: Lottie.asset(
          'assets/wetaher_condition/umbrella.json',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
