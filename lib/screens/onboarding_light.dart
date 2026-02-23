import 'package:flutter/material.dart';
import 'package:evently_app/app_theme.dart';
import 'package:evently_app/screens/onboarding_screen.dart';

class OnboardingLight extends StatelessWidget {
  static const String routeName = 'onboarding_light';

  const OnboardingLight({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),

              Center(
                child: Image.asset('assets/images/eventlyblue.png', height: 40),
              ),

              Expanded(
                flex: 5,
                child: Image.asset(
                  'assets/images/beingcreative.png',
                  fit: BoxFit.contain,
                ),
              ),

              Text(
                'Personalize Your Experience',
                style: TextStyle(
                  color: AppTheme.primarylight,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 24),

              _buildToggleRow("Language", "English", "Arabic"),

              const SizedBox(height: 20),

              _buildThemeToggleRow("Theme"),

              const Spacer(),

              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, OnboardingScreen.routeName);
                },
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
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleRow(String title, String option1, String option2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.primarylight,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.primarylight),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              _buildToggleItem(option1, true),
              _buildToggleItem(option2, false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildThemeToggleRow(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.primarylight,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.primarylight),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              _buildThemeIcon(Icons.wb_sunny, true), // شمس مختارة
              _buildThemeIcon(Icons.nightlight_round, false), // قمر
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildToggleItem(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primarylight : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : AppTheme.primarylight,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildThemeIcon(IconData icon, bool isSelected) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primarylight : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: isSelected ? Colors.white : AppTheme.primarylight,
        size: 20,
      ),
    );
  }
}
