import 'dart:async';
import 'package:flutter/material.dart';
import 'package:evently_app/screens/onboarding_light.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = 'splash';
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, 'onboarding_light');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(
            child: Image.asset('assets/images/eventlyblue.png', width: 200),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: Image.asset('assets/images/route_logo.png', height: 50),
            ),
          ),
        ],
      ),
    );
  }
}
