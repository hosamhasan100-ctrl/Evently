import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evently_app/app_theme.dart';
import 'package:evently_app/screens/register_screen.dart';
import 'package:evently_app/screens/home_screen.dart';
import 'package:evently_app/screens/forget_password_screen.dart';
import 'package:evently_app/widgets/default_text_form_field.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = 'login';

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),

                Image.asset(
                  'assets/images/eventlyblue.png',
                  height: 150,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 40),

                const DefaultTextFormField(
                  hintText: 'Email',
                  prefixIconImageName: 'email',
                ),
                const SizedBox(height: 16),

                const DefaultTextFormField(
                  hintText: 'Password',
                  prefixIconImageName: 'password',
                  suffixIconImageName: 'eye',
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        ForgetPasswordScreen.routeName,
                      );
                    },
                    child: const Text(
                      "Forget Password?",
                      style: TextStyle(
                        color: AppTheme.primarylight,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      HomeScreen.routeName,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primarylight,
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don’t have an account? ",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, RegisterScreen.routeName);
                      },
                      child: const Text(
                        "Create Account",
                        style: TextStyle(
                          color: AppTheme.primarylight,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                const Row(
                  children: [
                    Expanded(child: Divider(thickness: 1, endIndent: 15)),
                    Text(
                      "Or",
                      style: TextStyle(
                        color: AppTheme.primarylight,
                        fontSize: 16,
                      ),
                    ),
                    Expanded(child: Divider(thickness: 1, indent: 15)),
                  ],
                ),
                const SizedBox(height: 24),

                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 56),
                    side: const BorderSide(
                      color: AppTheme.primarylight,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/icons/icongoogle.svg',
                        height: 24,
                        width: 24,

                        placeholderBuilder: (BuildContext context) =>
                            const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Login with Google",
                        style: TextStyle(
                          color: AppTheme.primarylight,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
