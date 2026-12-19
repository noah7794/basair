import 'package:flutter/material.dart';

/// مسؤول عن اختيار الأيقونة المناسبة لكل تصنيف في المكتبة.
///
/// نستخدم iconKey القادم من بيانات التصنيف،
/// حتى لا نحتاج إلى وضع الأيقونات داخل بيانات الأقسام نفسها.
class LibraryCategoryIcon {
  /// يمنع إنشاء كائن من هذا الصنف؛ فهو يحتوي على دالة مساعدة فقط.
  LibraryCategoryIcon._();

  /// تحويل مفتاح التصنيف إلى أيقونة مناسبة.
  static IconData getIcon(String iconKey) {
    switch (iconKey) {
      case 'hadith':
        return Icons.auto_stories_rounded;

      case 'aqeedah':
        return Icons.shield_outlined;

      case 'fiqh':
        return Icons.balance_rounded;

      case 'tafsir':
        return Icons.menu_book_rounded;

      case 'seerah':
        return Icons.mosque_rounded;

      case 'hadith_sciences':
        return Icons.fact_check_rounded;

      case 'arabic_language':
        return Icons.edit_note_rounded;

      case 'history':
        return Icons.account_balance_rounded;

      case 'ethics':
        return Icons.spa_rounded;

      case 'general':
        return Icons.library_books_rounded;

      default:
        // أيقونة افتراضية إذا أضفنا تصنيفًا جديدًا
        // ولم نحدد أيقونته بعد.
        return Icons.menu_book_rounded;
    }
  }
}
