import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_new_project/app_theme.dart';
import '../widgets/default_text_form_field.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = 'login';

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    TextTheme textTheme = Theme.of(context).textTheme;
    Color primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: AppTheme.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: screenSize.height * 0.1),
              Image.asset(
                'assets/images/eventlyblue.png',
                height: screenSize.height * 0.23,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 24),

              DefaultTextFormField(
                hintText: 'Email',
                prefixIconImageName: 'email',
              ),

              const SizedBox(height: 16),

              // حقل الباسورد
              DefaultTextFormField(
                hintText: 'Password',
                prefixIconImageName: 'lock',
                suffixIconImageName: 'eye',
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forget Password?",
                    style: textTheme.titleSmall!.copyWith(
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  minimumSize: Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Login",
                  style: textTheme.titleMedium!.copyWith(color: Colors.white),
                ),
              ),

              const SizedBox(height: 16),
              const Text("Or", style: TextStyle(color: Color(0xFF5669FF))),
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
                      "Login with Google",
                      style: textTheme.titleMedium!.copyWith(
                        color: primaryColor,
                      ),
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
