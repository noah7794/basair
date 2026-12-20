import 'package:flutter/material.dart';

import 'category_card.dart';
import '../../../scholars/presentation/pages/scholars_page.dart';
import '../../../quran/presentation/pages/quran_page.dart';

/// قسم استكشف المعرفة في الصفحة الرئيسية.
///
/// مسؤوليات هذا الملف:
/// 1. عرض عنوان القسم.
/// 2. تحديد الأقسام وأيقوناتها وألوانها.
/// 3. عرض الأقسام أفقيًا.
/// 4. التعامل مع الضغط على كل قسم.
///
/// تصميم الأيقونة الواحدة موجود في category_card.dart.
class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  // ==========================================================
  // إعدادات التصميم العامة
  // ==========================================================

  // اللون الأخضر الأساسي للتطبيق.
  static const Color _primaryColor = Color(0xFF12645F);

  // لون النص الرئيسي.
  static const Color _titleColor = Color(0xFF203B38);

  // حجم عنوان القسم.
  static const double _titleFontSize = 17;

  // المسافة بين العنوان والأيقونات.
  static const double _titleToCardsSpacing = 16;

  // ارتفاع المنطقة التي تحتوي على الأيقونات.
  static const double _cardsAreaHeight = 108;

  // المسافة بين الأقسام.
  static const double _cardSpacing = 10;

  // المسافة بين القائمة وحافة الشاشة.
  static const double _horizontalPadding = 12;

  // المسافة أسفل القسم.
  static const double _bottomSpacing = 16;

  // ==========================================================
  // بيانات الأقسام
  //
  // ترتيب العناصر هنا يبدأ من اليمين عند استخدام
  // اتجاه الواجهة العربي RTL.
  //
  // هذه بيانات مؤقتة للتصميم، ويمكن ربطها بالخادم لاحقًا.
  // ==========================================================

  static const List<_CategoryData> _categories = [
    _CategoryData(
      title: 'القرآن',
      subtitle: 'القرآن الكريم',
      icon: Icons.menu_book_rounded,
      iconColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFF167D83),
    ),
    _CategoryData(
      title: 'الحديث',
      subtitle: 'الحديث النبوي',
      icon: Icons.auto_stories_rounded,
      iconColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFF8C5AB0),
    ),
    _CategoryData(
      title: 'التفسير',
      subtitle: 'تفسير القرآن',
      icon: Icons.menu_book_rounded,
      iconColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFF159B78),
    ),
    _CategoryData(
      title: 'العلماء',
      subtitle: 'علماء الإسلام',
      icon: Icons.school_rounded,
      iconColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFF398BC0),
    ),
    _CategoryData(
      title: 'المكتبة',
      subtitle: 'المكتبة الإسلامية',
      icon: Icons.local_library_rounded,
      iconColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFFD18A43),
    ),
    _CategoryData(
      title: 'البحث العلمي',
      subtitle: 'البحث العلمي',
      icon: Icons.manage_search_rounded,
      iconColor: Color(0xFFFFFFFF),
      backgroundColor: Color(0xFF5876B9),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ======================================================
        // أولًا: عنوان استكشف المعرفة
        // ======================================================

        Padding(
          padding: const EdgeInsetsDirectional.only(
            start: _horizontalPadding,
            end: _horizontalPadding,
          ),
          child: Row(
            children: [
              // الشريط الأخضر بجانب العنوان.
              Container(
                width: 4,
                height: 25,
                decoration: BoxDecoration(
                  color: _primaryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),

              const SizedBox(width: 10),

              // عنوان القسم.
              const Expanded(
                child: Text(
                  'استكشف المعرفة',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: _titleFontSize,
                    fontWeight: FontWeight.w800,
                    color: _titleColor,
                  ),
                ),
              ),

              // شارة الأقسام.
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5F2EF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'الأقسام',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: _primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),

        // المسافة بين العنوان والأيقونات.
        const SizedBox(height: _titleToCardsSpacing),

        // ======================================================
        // ثانيًا: عرض الأيقونات أفقيًا
        // ======================================================

        SizedBox(
          height: _cardsAreaHeight,
          child: ListView.separated(
            // ترتيب القائمة أفقي.
            scrollDirection: Axis.horizontal,

            // نترك مساحة صغيرة عند جانبي الشاشة.
            padding: const EdgeInsetsDirectional.only(
              start: _horizontalPadding,
              end: _horizontalPadding,
              top: 2,
              bottom: 4,
            ),

            // عدد العناصر الموجودة في القائمة.
            itemCount: _categories.length,

            // المسافة بين الأيقونات.
            separatorBuilder: (context, index) {
              return const SizedBox(width: _cardSpacing);
            },

            // إنشاء بطاقة لكل قسم.
            itemBuilder: (context, index) {
              final category = _categories[index];

              return CategoryCard(
                title: category.title,
                icon: category.icon,
                iconColor: category.iconColor,
                backgroundColor: category.backgroundColor,

                // التعامل مع الضغط على القسم.
                onTap: () {
                  if (category.title == 'القرآن') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QuranPage(),
                      ),
                    );
                    return;
                  }

                  // إذا ضغط المستخدم على قسم العلماء.
                  if (category.title == 'العلماء') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ScholarsPage(),
                      ),
                    );
                  } else {
                    // الأقسام الأخرى ستُربط بصفحاتها لاحقًا.
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'سيتم فتح قسم ${category.subtitle} لاحقًا',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
              );
            },
          ),
        ),

        // المسافة قبل القسم التالي.
        const SizedBox(height: _bottomSpacing),
      ],
    );
  }
}

/// نموذج داخلي لبيانات القسم الواحد.
///
/// فصل البيانات عن التصميم يجعل إضافة الأقسام وتعديلها أسهل.
class _CategoryData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  const _CategoryData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
  });
}
