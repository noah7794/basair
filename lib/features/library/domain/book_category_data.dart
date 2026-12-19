import 'models/book_category.dart';

/// التصنيفات الأولية لمكتبة بصائر.
///
/// هذه بيانات تجريبية ثابتة داخل التطبيق.
/// لاحقًا يمكن استبدالها ببيانات تأتي من قاعدة البيانات،
/// ليتمكن مدير المحتوى من إضافة التصنيفات وتعديلها.
const List<BookCategory> initialBookCategories = [
  BookCategory(
    id: 'hadith',
    name: 'الحديث النبوي',
    description: 'كتب الحديث وشروحه',
    iconKey: 'hadith',
    sortOrder: 1,
  ),
  BookCategory(
    id: 'aqeedah',
    name: 'العقيدة',
    description: 'كتب العقيدة الإسلامية',
    iconKey: 'aqeedah',
    sortOrder: 2,
  ),
  BookCategory(
    id: 'fiqh',
    name: 'الفقه',
    description: 'كتب الفقه وأحكامه',
    iconKey: 'fiqh',
    sortOrder: 3,
  ),
  BookCategory(
    id: 'tafsir',
    name: 'التفسير وعلوم القرآن',
    description: 'كتب تفسير القرآن وعلومه',
    iconKey: 'tafsir',
    sortOrder: 4,
  ),
  BookCategory(
    id: 'seerah',
    name: 'السيرة النبوية',
    description: 'كتب السيرة وشمائل النبي ﷺ',
    iconKey: 'seerah',
    sortOrder: 5,
  ),
  BookCategory(
    id: 'hadith_sciences',
    name: 'علوم الحديث',
    description: 'مصطلح الحديث وقواعده',
    iconKey: 'hadith_sciences',
    sortOrder: 6,
  ),
  BookCategory(
    id: 'arabic_language',
    name: 'اللغة العربية',
    description: 'النحو والبلاغة واللغة',
    iconKey: 'arabic_language',
    sortOrder: 7,
  ),
  BookCategory(
    id: 'islamic_history',
    name: 'التاريخ الإسلامي',
    description: 'كتب التاريخ والتراجم',
    iconKey: 'history',
    sortOrder: 8,
  ),
  BookCategory(
    id: 'ethics',
    name: 'التزكية والأخلاق',
    description: 'كتب الأخلاق وتهذيب النفس',
    iconKey: 'ethics',
    sortOrder: 9,
  ),
  BookCategory(
    id: 'general',
    name: 'كتب متنوعة',
    description: 'مؤلفات في مجالات مختلفة',
    iconKey: 'general',
    sortOrder: 10,
  ),
];
