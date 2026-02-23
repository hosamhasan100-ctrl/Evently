import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NavBarIcon extends StatelessWidget {
  final String imageName;
  final Color? color; // إضافة خاصية اللون

  const NavBarIcon({
    super.key,
    required this.imageName,
    this.color, // اختيارية
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/$imageName.svg',
      height: 24,
      width: 24,
      fit: BoxFit.scaleDown,
      // دي الطريقة الصح لتغيير لون الـ SVG في الإصدارات الجديدة
      colorFilter: color != null
          ? ColorFilter.mode(color!, BlendMode.srcIn)
          : null,
    );
  }
}
