import 'package:flutter/material.dart';

/// بطاقة قسم واحدة في الشاشة الرئيسية.
///
/// تتكون البطاقة من:
/// 1. مربع ملون يحتوي على الأيقونة.
/// 2. اسم القسم أسفل الأيقونة.
class CategoryCard extends StatelessWidget {
  // البيانات التي يستقبلها القسم.
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const CategoryCard({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    this.onTap,
  });

  // ==========================================================
  // إعدادات التصميم
  // يمكنك تعديل هذه القيم لتغيير أحجام البطاقة.
  // ==========================================================

  // عرض المساحة المخصصة للقسم الواحد.
  static const double cardWidth = 86;

  // عرض وارتفاع مربع الأيقونة.
  static const double iconBoxSize = 55;

  // حجم الأيقونة داخل المربع.
  static const double iconSize = 30;

  // حجم اسم القسم.
  static const double titleFontSize = 12;

  // المسافة بين الأيقونة واسم القسم.
  static const double titleSpacing = 8;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: cardWidth,
      child: InkWell(
        onTap: onTap,

        // جعل منطقة الضغط ذات زوايا دائرية.
        borderRadius: BorderRadius.circular(16),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // مربع الأيقونة الملون.
            Container(
              width: iconBoxSize,
              height: iconBoxSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Icon(
                icon,
                size: iconSize,
                color: iconColor,
              ),
            ),

            // المسافة بين الأيقونة والنص.
            const SizedBox(height: titleSpacing),

            // اسم القسم.
            SizedBox(
              width: cardWidth,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF203B38),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
