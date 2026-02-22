import 'package:flutter/material.dart';
import 'package:my_new_project/app_theme.dart';

class OnboardingLight extends StatelessWidget {
  static const String routeName = 'onboarding_light';

  const OnboardingLight({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Image.asset('assets/images/splash_logo.png', height: 40),

              Expanded(
                flex: 4,
                child: Image.asset('assets/images/beingcreative.png'),
              ),

              Text(
                'Personalize Your Experience',
                style: textTheme.headlineSmall!.copyWith(
                  color: AppTheme.primarylight,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.',
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),

              const SizedBox(height: 24),

              _buildToggleRow('Language', ['English', 'Arabic'], textTheme),
              const SizedBox(height: 16),
              _buildToggleRow(
                'Theme',
                ['Light', 'Dark'],
                textTheme,
                isTheme: true,
              ),

              const Spacer(),

              GestureDetector(
                onTap: () {},
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      'assets/images/Main_btn.png',
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                    const Text(
                      "Let's start",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleRow(
    String title,
    List<String> options,
    TextTheme textTheme, {
    bool isTheme = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: textTheme.titleLarge!.copyWith(color: AppTheme.primarylight),
        ),
        Text(
          options[0],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppTheme.primarylight,
          ),
        ),
      ],
    );
  }
}
