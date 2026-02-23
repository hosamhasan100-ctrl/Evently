import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evently_app/app_theme.dart';

class DefaultTextFormField extends StatelessWidget {
  final String hintText; // خليتها final عشان الـ Best Practices
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final String? prefixIconImageName;
  final String? suffixIconImageName;

  const DefaultTextFormField({
    super.key,
    required this.hintText,
    this.controller,
    this.onChanged,
    this.validator,
    this.prefixIconImageName,
    this.suffixIconImageName,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      validator: validator,
      cursorColor: AppTheme.primarylight, // لون المؤشر
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),

        // تحسين الـ Prefix Icon
        prefixIcon: prefixIconImageName == null
            ? null
            : Padding(
                padding: const EdgeInsets.all(12.0),
                child: SvgPicture.asset(
                  'assets/icons/$prefixIconImageName.svg',
                  colorFilter: const ColorFilter.mode(
                    AppTheme.primarylight,
                    BlendMode.srcIn,
                  ),
                ),
              ),

        // تحسين الـ Suffix Icon
        suffixIcon: suffixIconImageName == null
            ? null
            : Padding(
                padding: const EdgeInsets.all(12.0),
                child: SvgPicture.asset(
                  'assets/icons/$suffixIconImageName.svg',
                  colorFilter: const ColorFilter.mode(
                    AppTheme.primarylight,
                    BlendMode.srcIn,
                  ),
                ),
              ),

        // شكل الحقل (Borders)
        border: _buildBorder(Colors.grey),
        enabledBorder: _buildBorder(Colors.grey),
        focusedBorder: _buildBorder(AppTheme.primarylight),
        errorBorder: _buildBorder(Colors.red),
        focusedErrorBorder: _buildBorder(Colors.red),

        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ),
      ),
    );
  }

  // ميثود مساعدة لتوحيد شكل الـ Border
  OutlineInputBorder _buildBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: 1.5),
    );
  }
}
