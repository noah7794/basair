/// نموذج بيانات العالم في تطبيق بصائر.
///
/// هذا الملف مسؤول عن بيانات العالم فقط، وليس عن تصميم الواجهة.
/// لاحقًا يمكن تعبئة هذه البيانات من قاعدة بيانات أو مدير المحتوى.
class Scholar {
  // معرّف فريد للعالم.
  final String id;

  // المعلومات الأساسية.
  final String name;
  final String specialty;
  final String era;
  final String imagePath;

  // النبذة المختصرة والسيرة الموسعة.
  final String biography;
  final String fullBiography;

  // معلومات إضافية عن حياة العالم.
  final String? birthPlace;
  final String? deathPlace;
  final String? birthDate;
  final String? deathDate;

  // الشيوخ والتلاميذ والمؤلفات.
  final List<String> teachers;
  final List<String> students;
  final List<String> books;

  const Scholar({
    required this.id,
    required this.name,
    required this.specialty,
    required this.era,
    required this.biography,
    required this.imagePath,

    // نجعل الحقول الجديدة اختيارية حتى لا نضطر
    // إلى توفير معلومات غير متاحة عن كل عالم.
    this.fullBiography = '',
    this.birthPlace,
    this.deathPlace,
    this.birthDate,
    this.deathDate,

    // القوائم فارغة افتراضيًا إذا لم تُضف معلوماتها.
    this.teachers = const [],
    this.students = const [],
    this.books = const [],
  });
}
