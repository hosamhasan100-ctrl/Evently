import 'package:flutter/material.dart';
import 'package:evently_app/app_theme.dart';

class EventItem extends StatelessWidget {
  final String imageName;
  final String title;
  final String dateDay;
  final String dateMonth;
  final bool isFavorite; // إضافة حالة المفضل

  const EventItem({
    super.key,
    required this.imageName,
    required this.title,
    required this.dateDay,
    required this.dateMonth,
    this.isFavorite = false, // القيمة الافتراضية
  });

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    TextTheme textTheme = Theme.of(context).textTheme;
    Color primaryColor = Theme.of(context).primaryColor;

    return Container(
      // إضافة Shadow خفيف للكارت عشان يبرز عن الخلفية
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          // الصورة الأساسية
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/$imageName.png',
              height: screenSize.height * 0.23,
              width: double.infinity,
              fit: BoxFit.cover, // تغيير لـ cover لشكل أفضل
            ),
          ),

          // مربع التاريخ (أعلى اليسار)
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.white.withOpacity(
                0.85,
              ), // استخدام أبيض صريح مع شفافية
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  dateDay,
                  style: textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                    height: 1.1,
                  ),
                ),
                Text(
                  dateMonth,
                  style: textTheme.titleSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
          ),

          // شريط العنوان (أسفل الكارت)
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: textTheme.titleSmall!.copyWith(
                        color: AppTheme.black,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_outline,
                    color: primaryColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
