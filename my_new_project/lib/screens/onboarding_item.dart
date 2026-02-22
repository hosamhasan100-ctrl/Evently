import 'package:flutter/material.dart';
import 'package:my_new_project/app_theme.dart';

class OnboardingItem extends StatelessWidget {
  final String imageName;
  final String title;
  final String desc;
  final String buttonText;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const OnboardingItem({
    super.key,
    required this.imageName,
    required this.title,
    required this.desc,
    required this.buttonText,
    required this.isFirst,
    required this.isLast,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Image.asset('assets/images/eventlyblue.png', height: 40),
        ),
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Image.asset(
              'assets/images/$imageName.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.primarylight,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  desc,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    height: 1.4,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    if (!isFirst)
                      IconButton(
                        onPressed: onBack,
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppTheme.primarylight,
                        ),
                        style: IconButton.styleFrom(
                          side: const BorderSide(color: AppTheme.primarylight),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                    if (!isFirst) const SizedBox(width: 16),

                    Expanded(
                      child: GestureDetector(
                        onTap: onNext,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              'assets/images/Main_btn.png',
                              width: double.infinity,
                              fit: BoxFit.contain,
                            ),
                            Text(
                              buttonText,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
