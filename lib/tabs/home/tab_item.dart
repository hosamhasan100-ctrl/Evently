import 'package:flutter/material.dart';
import 'package:my_new_project/app_theme.dart';

class TabItem extends StatelessWidget {
  String label;
  IconData icon;
  final bool isSelected;
  TabItem({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
  });
  @override
  Widget build(BuildContext context) {
    Color primaryColor = Theme.of(context).primaryColor;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: isSelected ? primaryColor : AppTheme.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? AppTheme.white : primaryColor),
          SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: isSelected ? AppTheme.white : AppTheme.black,
            ),
          ),
        ],
      ),
    );
  }
}
