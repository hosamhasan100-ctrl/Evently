import 'package:flutter/material.dart';
import 'package:evently_app/app_theme.dart';
import '../widgets/default_text_form_field.dart';

class ForgetPasswordScreen extends StatelessWidget {
  static const String routeName = 'forget-password';

  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    TextTheme textTheme = Theme.of(context).textTheme;

    Color primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Forget Password",
          style: textTheme.titleMedium!.copyWith(
            color: AppTheme.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.primarylight),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // الصورة التوضيحية
              Image.asset(
                'assets/images/changesetting.png',
                height: screenSize.height * 0.40,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 24),

              DefaultTextFormField(
                hintText: 'Email',
                prefixIconImageName: 'email',
              ),

              const SizedBox(height: 32),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primarylight,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Reset link sent to your email!'),
                    ),
                  );

                  Future.delayed(const Duration(seconds: 1), () {
                    Navigator.pop(context);
                  });
                },
                child: Text(
                  "Reset Password",
                  style: textTheme.titleMedium!.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
