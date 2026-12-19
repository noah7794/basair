/// نموذج بيانات الكتاب في مكتبة بصائر.
///
/// يحتوي على المعلومات الأساسية للكتاب.
/// نفصل البيانات عن التصميم حتى يسهل تطوير التطبيق مستقبلًا.
class Book {
  /// معرف فريد للكتاب.
  final String id;

  /// عنوان الكتاب.
  final String title;

  /// معرف المؤلف لربط الكتاب بصفحة العالم.
  final String authorId;

  /// اسم المؤلف الذي يظهر للمستخدم.
  final String authorName;

  /// معرف القسم الذي ينتمي إليه الكتاب.
  final String categoryId;

  /// اسم القسم الذي يظهر للمستخدم.
  final String categoryName;

  /// مسار صورة غلاف الكتاب.
  final String coverImage;

  /// وصف مختصر للكتاب.
  final String description;

  /// وصف تفصيلي للكتاب، ويمكن إضافته لاحقًا.
  final String fullDescription;

  /// سنة وفاة المؤلف، إذا توفرت.
  final String? authorDeathDate;

  /// هل الكتاب مميز ويظهر في قسم الكتب المميزة؟
  final bool isFeatured;

  /// هل الكتاب منشور ويمكن عرضه للمستخدم؟
  final bool isPublished;

  const Book({
    required this.id,
    required this.title,
    required this.authorId,
    required this.authorName,
    required this.categoryId,
    required this.categoryName,
    required this.coverImage,
    required this.description,
    this.fullDescription = '',
    this.authorDeathDate,
    this.isFeatured = false,
    this.isPublished = true,
  });
}
