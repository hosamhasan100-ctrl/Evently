import 'package:flutter/material.dart';
import 'package:evently_app/app_theme.dart';
import 'package:evently_app/screens/home_screen.dart';
import 'package:evently_app/screens/splash_screen.dart';
import 'package:evently_app/screens/onboarding_light.dart';
import 'package:evently_app/screens/onboarding_screen.dart';
import 'package:evently_app/screens/login_screen.dart';
import 'package:evently_app/screens/register_screen.dart';
import 'package:evently_app/screens/forget_password_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EventlyApp());
}

class EventlyApp extends StatelessWidget {
  const EventlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Evently',
      initialRoute: SplashScreen.routeName,
      routes: {
        // شلنا كلمة const من هنا عشان دي اللي كانت عاملة المشكلة
        SplashScreen.routeName: (_) => SplashScreen(),

        // تأكد إن OnboardingLight موجودة عندك في الـ screens
        OnboardingLight.routeName: (_) => const OnboardingLight(),

        OnboardingScreen.routeName: (_) => const OnboardingScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        RegisterScreen.routeName: (_) => const RegisterScreen(),
        ForgetPasswordScreen.routeName: (_) => const ForgetPasswordScreen(),
        HomeScreen.routeName: (_) => const HomeScreen(),
      },
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
    );
  }
}
