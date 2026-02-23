import 'package:flutter/material.dart';
import 'package:evently_app/app_theme.dart';

class TabItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;

  const TabItem({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    // استخدمنا AppTheme.primarylight مباشرة لضمان الثبات
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primarylight : Colors.transparent,
        borderRadius: BorderRadius.circular(
          20,
        ), // خليتها دائرية أكتر زي الفيجما
        border: Border.all(color: AppTheme.primarylight, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // عشان الكونتينر ميخدش عرض الشاشة كله
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.white : AppTheme.primarylight,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: isSelected ? Colors.white : AppTheme.primarylight,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
