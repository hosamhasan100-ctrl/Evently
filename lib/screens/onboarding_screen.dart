import 'package:flutter/material.dart';
import 'onboarding_item.dart';
import 'package:my_new_project/screens/home_screen.dart';
import 'package:my_new_project/app_theme.dart';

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
      body: PageView(
        controller: _pageController,
        children: [
          OnboardingItem(
            imageName: 'group',
            title: 'Find Events That Inspire You',
            desc:
                'Dive into a world of events crafted to fit your unique interests. Whether you’re into live music, art workshops, or professional networking.',
            buttonText: 'Next',
            isFirst: true,
            isLast: false,
            onNext: () => _moveNext(),
            onBack: () {},
          ),

          OnboardingItem(
            imageName: 'group_2',
            title: 'Effortless Event Planning',
            desc:
                'Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders.',
            buttonText: 'Next',
            isFirst: false,
            isLast: false,
            onNext: () => _moveNext(),
            onBack: () => _moveBack(),
          ),

          OnboardingItem(
            imageName: 'social-media',
            title: 'Connect with Friends & Share Moments',
            desc:
                'Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together.',
            buttonText: 'Get started',
            isFirst: false,
            isLast: true,
            onNext: () {
              Navigator.pushReplacementNamed(context, HomeScreen.routeName);
            },
            onBack: () => _moveBack(),
          ),
        ],
      ),
    );
  }

  void _moveNext() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _moveBack() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}
