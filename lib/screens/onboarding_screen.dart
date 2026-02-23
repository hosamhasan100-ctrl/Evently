import 'package:evently_app/screens/onboarding_item.dart';
import 'package:flutter/material.dart';
import 'package:evently_app/screens/login_screen.dart';
// تأكد أن هذا هو المسار الوحيد لـ OnboardingItem

class OnboardingScreen extends StatefulWidget {
  static const String routeName = 'onboarding';

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          children: [
            // الصفحة الأولى - صورة group.png
            OnboardingItem(
              imageName: 'group',
              title: 'Find Events Near You',
              desc:
                  'Discover all the amazing events happening in your city with ease.',
              buttonText: 'Next',
              isFirst: true,
              isLast: false,
              onNext: _moveNext,
              onBack: () {},
            ),

            // الصفحة الثانية - صورة group_2.png
            OnboardingItem(
              imageName: 'group_2',
              title: 'Book Your Favorite Event',
              desc:
                  'Stay updated with your favorite events and book tickets quickly.',
              buttonText: 'Next',
              isFirst: false,
              isLast: false,
              onNext: _moveNext,
              onBack: _moveBack,
            ),

            // الصفحة الثالثة - صورة socialmedia.png
            OnboardingItem(
              imageName: 'socialmedia',
              title: 'Stay Notified',
              desc: 'Get personalized notifications so you never miss a beat.',
              buttonText: 'Get Started',
              isFirst: false,
              isLast: true,
              onNext: () {
                Navigator.pushReplacementNamed(context, LoginScreen.routeName);
              },
              onBack: _moveBack,
            ),
          ],
        ),
      ),
    );
  }

  void _moveNext() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _moveBack() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }
}
