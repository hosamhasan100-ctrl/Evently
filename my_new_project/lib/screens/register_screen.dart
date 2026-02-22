import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_new_project/app_theme.dart';
import '../widgets/default_text_form_field.dart';

class RegisterScreen extends StatelessWidget {
  static const String routeName = 'register';

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    Color primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(title: const Text("Register"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                'assets/images/eventlyblue.png',
                height: screenSize.height * 0.23,
              ),
              const SizedBox(height: 24),
              DefaultTextFormField(
                hintText: 'Name',
                prefixIconImageName: 'user',
              ),
              const SizedBox(height: 16),
              DefaultTextFormField(
                hintText: 'Email',
                prefixIconImageName: 'email',
              ),
              const SizedBox(height: 16),
              DefaultTextFormField(
                hintText: 'Password',
                prefixIconImageName: 'lock',
                suffixIconImageName: 'eye',
              ),
              const SizedBox(height: 16),
              DefaultTextFormField(
                hintText: 'Re-password',
                prefixIconImageName: 'lock',
                suffixIconImageName: 'eye',
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "Create Account",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 16),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: BorderSide(color: primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/icons/google.svg', width: 24),
                    const SizedBox(width: 12),
                    Text(
                      "Sign up with Google",
                      style: TextStyle(color: primaryColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
