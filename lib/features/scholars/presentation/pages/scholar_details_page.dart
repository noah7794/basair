import 'package:flutter/material.dart';

import '../../../../core/theme/basair_colors.dart';
import '../../domain/models/scholar.dart';

import '../../../library/domain/book_data.dart';
import '../../../library/domain/models/book.dart';
import '../../../library/presentation/pages/book_details_page.dart';

/// صفحة تفاصيل العالم في تطبيق بصائر.
///
/// تعرض:
/// 1. صورة العالم ومعلوماته الأساسية.
/// 2. نبذة مختصرة وسيرة موسعة.
/// 3. معلومات المولد والوفاة والشيوخ والتلاميذ.
/// 4. المؤلفات المرتبطة ببيانات المكتبة.
///
/// عند الضغط على كتاب، تُفتح صفحة تفاصيل الكتاب نفسها
/// المستخدمة في قسم المكتبة.
class ScholarDetailsPage extends StatefulWidget {
  final Scholar scholar;

  const ScholarDetailsPage({
    super.key,
    required this.scholar,
  });

  @override
  State<ScholarDetailsPage> createState() => _ScholarDetailsPageState();
}

class _ScholarDetailsPageState extends State<ScholarDetailsPage> {
  // هل السيرة الكاملة ظاهرة؟
  bool _showFullBiography = false;

  // حالة زر المفضلة داخل هذه الصفحة.
  bool _isFavorite = false;

  // اختصار للوصول إلى بيانات العالم.
  Scholar get scholar => widget.scholar;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: BasairColors.cream,

        // شريط علوي بسيط.
        appBar: AppBar(
          title: const Text('صفحة العالم'),
          centerTitle: true,
          backgroundColor: BasairColors.cream,
          foregroundColor: BasairColors.mainText,
          elevation: 0,
        ),

        // جميع أجزاء الصفحة قابلة للتمرير.
        body: ListView(
          padding: EdgeInsets.zero,
          children: [
            // الصورة الكبيرة واسم العالم.
            _buildHeroSection(),

            // النبذة والمعلومات والمؤلفات.
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 22, 18, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBiographySection(),
                  const SizedBox(height: 26),
                  _buildInformationSection(),
                  const SizedBox(height: 26),
                  _buildBooksSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // القسم الأول: صورة العالم واسمه.
  // =========================================================

  Widget _buildHeroSection() {
    return SizedBox(
      height: 350,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // صورة العالم في الخلفية.
          Image.asset(
            scholar.imagePath,
            fit: BoxFit.cover,

            // تظهر أيقونة بديلة إذا تعذر تحميل الصورة.
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: BasairColors.primaryGreen,
                child: const Icon(
                  Icons.person_rounded,
                  size: 100,
                  color: Colors.white,
                ),
              );
            },
          ),

          // طبقة داكنة تساعد على وضوح النص فوق الصورة.
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.08),
                  Colors.black.withOpacity(0.18),
                  BasairColors.primaryGreen.withOpacity(0.96),
                ],
              ),
            ),
          ),

          // زر المفضلة.
          Positioned(
            top: 18,
            left: 18,
            child: Material(
              color: Colors.white.withOpacity(0.16),
              shape: const CircleBorder(),
              child: IconButton(
                tooltip: 'إضافة إلى المفضلة',
                onPressed: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        _isFavorite
                            ? 'تم تحديد العالم كمفضل'
                            : 'تم إلغاء تحديد العالم كمفضل',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                icon: Icon(
                  _isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: _isFavorite ? Colors.redAccent : Colors.white,
                  size: 27,
                ),
              ),
            ),
          ),

          // اسم العالم والمعلومات الأساسية.
          Positioned(
            right: 22,
            left: 22,
            bottom: 28,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scholar.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(
                      Icons.history_rounded,
                      color: BasairColors.lightGold,
                      size: 19,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        scholar.era,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // تخصص العالم.
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: BasairColors.lightGold.withOpacity(0.8),
                    ),
                  ),
                  child: Text(
                    scholar.specialty,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // القسم الثاني: النبذة المختصرة والسيرة الكاملة.
  // =========================================================

  Widget _buildBiographySection() {
    // إذا لم تُضف سيرة موسعة، نكتفي بالنبذة الحالية.
    final String fullBiography = scholar.fullBiography.trim();

    final bool hasFullBiography = fullBiography.isNotEmpty;

    final String displayedBiography = _showFullBiography && hasFullBiography
        ? fullBiography
        : scholar.biography;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: BasairColors.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: BasairColors.divider,
        ),
        boxShadow: [
          BoxShadow(
            color: BasairColors.primaryGreen.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle(
            title: 'نبذة عن العالم',
            icon: Icons.auto_stories_rounded,
          ),

          const SizedBox(height: 14),

          Text(
            displayedBiography.isEmpty
                ? 'لم تُضف النبذة التعريفية لهذا العالم بعد.'
                : displayedBiography,
            style: const TextStyle(
              color: BasairColors.secondaryText,
              fontSize: 14,
              height: 1.9,
            ),
            textAlign: TextAlign.justify,
          ),

          // لا يظهر الزر إلا إذا كانت هناك سيرة موسعة.
          if (hasFullBiography) ...[
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    _showFullBiography = !_showFullBiography;
                  });
                },
                icon: Icon(
                  _showFullBiography
                      ? Icons.expand_less_rounded
                      : Icons.menu_book_rounded,
                ),
                label: Text(
                  _showFullBiography
                      ? 'عرض النبذة المختصرة'
                      : 'قراءة السيرة كاملة',
                ),
                style: TextButton.styleFrom(
                  foregroundColor: BasairColors.primaryGreen,
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // =========================================================
  // القسم الثالث: المعلومات الإضافية عن العالم.
  // =========================================================

  Widget _buildInformationSection() {
    // نضيف المعلومات المتاحة فقط.
    final List<Widget> informationItems = [];

    if (_hasText(scholar.birthDate)) {
      informationItems.add(
        _buildInformationItem(
          icon: Icons.cake_outlined,
          title: 'تاريخ الميلاد',
          value: scholar.birthDate!,
        ),
      );
    }

    if (_hasText(scholar.birthPlace)) {
      informationItems.add(
        _buildInformationItem(
          icon: Icons.location_on_outlined,
          title: 'مكان المولد',
          value: scholar.birthPlace!,
        ),
      );
    }

    if (_hasText(scholar.deathDate)) {
      informationItems.add(
        _buildInformationItem(
          icon: Icons.event_outlined,
          title: 'تاريخ الوفاة',
          value: scholar.deathDate!,
        ),
      );
    }

    if (_hasText(scholar.deathPlace)) {
      informationItems.add(
        _buildInformationItem(
          icon: Icons.location_city_outlined,
          title: 'مكان الوفاة',
          value: scholar.deathPlace!,
        ),
      );
    }

    // لا نعرض قسمًا فارغًا.
    if (informationItems.isEmpty &&
        scholar.teachers.isEmpty &&
        scholar.students.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(
          title: 'معلومات عن العالم',
          icon: Icons.info_outline_rounded,
        ),
        const SizedBox(height: 14),
        ...informationItems,
        if (scholar.teachers.isNotEmpty) ...[
          const SizedBox(height: 14),
          _buildNamesList(
            title: 'أبرز الشيوخ',
            icon: Icons.school_outlined,
            names: scholar.teachers,
          ),
        ],
        if (scholar.students.isNotEmpty) ...[
          const SizedBox(height: 14),
          _buildNamesList(
            title: 'أبرز التلاميذ',
            icon: Icons.groups_outlined,
            names: scholar.students,
          ),
        ],
      ],
    );
  }

  /// بطاقة تعرض معلومة واحدة عن العالم.
  Widget _buildInformationItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: BasairColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: BasairColors.divider,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: BasairColors.gold,
            size: 23,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: BasairColors.secondaryText,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    color: BasairColors.mainText,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// عرض قائمة الشيوخ أو التلاميذ.
  Widget _buildNamesList({
    required String title,
    required IconData icon,
    required List<String> names,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: BasairColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: BasairColors.divider,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: BasairColors.primaryGreen,
                size: 21,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: BasairColors.mainText,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...names.map(
            (name) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.circle,
                    size: 6,
                    color: BasairColors.gold,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      name,
                      style: const TextStyle(
                        color: BasairColors.secondaryText,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // القسم الرابع: مؤلفات العالم المرتبطة بالمكتبة.
  // =========================================================

  Widget _buildBooksSection() {
    // نجلب الكتب من المصدر المشترك للمكتبة.
    // يجب أن يتطابق authorId مع scholar.id.
    final List<Book> scholarBooks = initialBooks.where((book) {
      return book.authorId == scholar.id && book.isPublished;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: _buildSectionTitle(
                title: 'أبرز المؤلفات',
                icon: Icons.menu_book_rounded,
              ),
            ),
            Text(
              '${scholarBooks.length} كتب',
              style: const TextStyle(
                color: BasairColors.secondaryText,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (scholarBooks.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: BasairColors.card,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: BasairColors.divider,
              ),
            ),
            child: const Text(
              'لا توجد كتب منشورة لهذا العالم في المكتبة حاليًا.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: BasairColors.secondaryText,
                fontSize: 13,
              ),
            ),
          )
        else
          ...scholarBooks.map(
            (book) => _buildBookItem(book: book),
          ),
      ],
    );
  }

  /// بطاقة كتاب قابلة للضغط.
  ///
  /// تستقبل كائن Book الحقيقي من بيانات المكتبة،
  /// وتفتح صفحة تفاصيل الكتاب نفسها.
  Widget _buildBookItem({
    required Book book,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: BasairColors.card,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: BasairColors.divider,
        ),
        boxShadow: [
          BoxShadow(
            color: BasairColors.primaryGreen.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(17),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          // الضغط على البطاقة يفتح تفاصيل الكتاب.
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookDetailsPage(
                  book: book,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(11),
            child: Row(
              children: [
                // غلاف مصغر بألوان هوية بصائر.
                Container(
                  width: 56,
                  height: 74,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: BasairColors.primaryGreen,
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(
                      color: BasairColors.gold.withOpacity(0.7),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: BasairColors.lightGold.withOpacity(0.7),
                      ),
                    ),
                    child: const Icon(
                      Icons.auto_stories_rounded,
                      color: BasairColors.lightGold,
                      size: 27,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // بيانات الكتاب.
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: BasairColors.mainText,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        book.authorName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: BasairColors.secondaryText,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        book.categoryName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: BasairColors.primaryGreen,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 5),

                const Icon(
                  Icons.chevron_left_rounded,
                  color: BasairColors.primaryGreen,
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================
  // عناصر مساعدة مشتركة داخل الصفحة.
  // =========================================================

  /// عنوان القسم مع أيقونة.
  Widget _buildSectionTitle({
    required String title,
    required IconData icon,
  }) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: BasairColors.lightGold.withOpacity(0.28),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: BasairColors.primaryGreen,
            size: 21,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: BasairColors.mainText,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  /// التحقق من أن النص موجود وغير فارغ.
  bool _hasText(String? value) {
    return value != null && value.trim().isNotEmpty;
  }
}
