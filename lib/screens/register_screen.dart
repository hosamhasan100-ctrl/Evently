import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evently_app/app_theme.dart';
import 'package:evently_app/widgets/default_text_form_field.dart';

class RegisterScreen extends StatelessWidget {
  static const String routeName = 'register';

  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent, // خليته شفاف تماماً
        elevation: 0,
        centerTitle: true,
        title: const Text("Register", style: TextStyle(color: Colors.black)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              // 1. اللوجو
              Image.asset('assets/images/eventlyblue.png', height: 120),
              const SizedBox(height: 30),

              // 2. حقول الإدخال
              const DefaultTextFormField(
                hintText: 'Name',
                prefixIconImageName: 'profile',
              ),
              const SizedBox(height: 16),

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
              const SizedBox(height: 16),

              const DefaultTextFormField(
                hintText: 'Re Password',
                prefixIconImageName: 'password',
                suffixIconImageName: 'eye',
              ),
              const SizedBox(height: 24),

              // 3. زرار Create Account الأساسي
              ElevatedButton(
                onPressed: () {
                  // Logic التسجيل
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
                  "Create Account",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 4. Already Have Account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already Have Account? ",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: AppTheme.primarylight,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // 5. زرار جوجل (المعدل لضمان ظهور الأيقونة)
              OutlinedButton(
                onPressed: () {
                  // Logic جوجل
                },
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
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/icongoogle.svg',
                      height: 24,
                      width: 24,
                      fit: BoxFit.contain,
                      // الحل السحري لضمان الرندر
                      placeholderBuilder: (context) => const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Sign up with Google",
                      style: TextStyle(
                        color: AppTheme.primarylight,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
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
}
