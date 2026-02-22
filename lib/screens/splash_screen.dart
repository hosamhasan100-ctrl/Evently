import 'dart:async';
import 'package:flutter/material.dart';
import 'package:my_new_project/screens/home_screen.dart' as home2;

class SplashScreen extends StatefulWidget {
  static const String routeName = 'splash';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // مؤقت لمدة 3 ثواني للانتقال لشاشة الهوم
    Timer(const Duration(seconds: 3), () {
      // بننادي الـ routeName اللي عرفناه في الـ HomeScreen
      Navigator.pushReplacementNamed(context, home2.HomeScreen.routeName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(
            child: Image.asset(
              'assets/images/splash_logo.png', // تأكد من وجود الصورة في الـ assets
              width: MediaQuery.of(context).size.width * 0.45,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/images/route_logo.png', width: 100),
                  const SizedBox(height: 8),
                  const Text(
                    'Supervised by Mohamed Nabil',
                    style: TextStyle(
                      color: Color(0xFF5669FF),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
