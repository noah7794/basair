import 'package:flutter/material.dart';

/// يمثل البيانات التي تحتاج إليها بطاقة استكشاف واحدة.
///
/// فصل البيانات عن الواجهة يجعل تعديل الأقسام وإضافة أقسام جديدة أسهل.
@immutable
class ExploreItem {
  const ExploreItem({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.buttonText,
    required this.icon,
    required this.backgroundColor,
    this.imagePath,
  });

  /// عنوان القسم، مثل: القرآن الكريم.
  final String title;

  /// العبارة القصيرة التي تظهر أسفل العنوان.
  final String subtitle;

  /// الوصف المختصر للقسم.
  final String description;

  /// النص الظاهر على زر الاستكشاف.
  final String buttonText;

  /// الأيقونة البديلة عندما لا توجد صورة للقسم.
  final IconData icon;

  /// اللون الأساسي لخلفية القسم.
  final Color backgroundColor;

  /// مسار الصورة الاختياري للقسم.
  final String? imagePath;
}
