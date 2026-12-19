/// نموذج بيانات قسم في مكتبة بصائر.
class BookCategory {
  /// المعرف الفريد للقسم.
  final String id;

  /// اسم القسم.
  final String name;

  /// وصف مختصر للقسم.
  final String description;

  /// رمز الأيقونة الذي ستستخدمه الواجهة.
  final String iconKey;

  /// هل يظهر القسم للمستخدمين؟
  final bool isVisible;

  /// ترتيب ظهور القسم في المكتبة.
  final int sortOrder;

  const BookCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.iconKey,
    this.isVisible = true,
    this.sortOrder = 0,
  });
}
