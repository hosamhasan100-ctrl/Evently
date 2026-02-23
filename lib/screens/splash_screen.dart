import 'dart:async';
import 'package:flutter/material.dart';
import 'package:evently_app/screens/onboarding_light.dart'; // استورد شاشة اللغة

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
      // 🎯 التعديل هنا: خليه يروح لـ OnboardingLight (اللي فيها beingcreative.png)
      Navigator.pushReplacementNamed(context, 'onboarding_light');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // عشان تليق مع اللوجو
      body: Stack(
        children: [
          Center(
            child: Image.asset('assets/images/eventlyblue.png', width: 200),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: Image.asset(
                'assets/images/route_logo.png', // تأكد إن الصورة دي موجودة بالاسم ده
                height: 50,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
