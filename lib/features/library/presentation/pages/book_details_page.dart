import 'package:flutter/material.dart';

import '../../domain/models/book.dart';
import 'book_reader_page.dart';

/// صفحة تفاصيل الكتاب في مكتبة بصائر.
///
/// تستقبل بيانات الكتاب وتعرض:
/// - غلاف الكتاب.
/// - عنوانه واسم مؤلفه.
/// - وصفه وتصنيفه.
/// - معلوماته الأساسية.
/// - أزرار القراءة والإضافة إلى مكتبتي.
class BookDetailsPage extends StatelessWidget {
  final Book book;

  const BookDetailsPage({
    super.key,
    required this.book,
  });

  // ═══════════════ ألوان الهوية ═══════════════

  static const Color primaryGreen = Color(0xFF155E63);
  static const Color darkGreen = Color(0xFF10464A);
  static const Color gold = Color(0xFFC6A15B);
  static const Color cream = Color(0xFFFAF8F2);
  static const Color mainText = Color(0xFF39332A);
  static const Color secondaryText = Color(0xFF827A6D);
  static const Color divider = Color(0xFFECE5D7);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: cream,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              // الغلاف ورأس الصفحة.
              SliverToBoxAdapter(
                child: _buildBookHero(context),
              ),

              // معلومات الكتاب.
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildBookInformation(),
                      const SizedBox(height: 24),
                      _buildDescription(),
                      const SizedBox(height: 24),
                      _buildMetadata(),
                      const SizedBox(height: 26),
                      _buildReadButton(context),
                      const SizedBox(height: 12),
                      _buildAddToLibraryButton(context),
                      const SizedBox(height: 28),
                      _buildContentsHeader(),
                      const SizedBox(height: 12),
                      _buildContentsPlaceholder(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════ الغلاف العلوي ═══════════════

  Widget _buildBookHero(BuildContext context) {
    return SizedBox(
      height: 295,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // الخلفية العلوية.
          Container(
            height: 245,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Color(0xFF103F42),
                  Color(0xFF155E63),
                  Color(0xFF315F58),
                ],
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(34),
              ),
            ),
          ),

          // زخارف الخلفية.
          Positioned(
            top: 28,
            right: -35,
            child: _buildDecorationCircle(150),
          ),

          Positioned(
            top: 65,
            left: -45,
            child: _buildDecorationCircle(130),
          ),

          // زر الرجوع.
          Positioned(
            top: 12,
            right: 16,
            child: Material(
              color: Colors.white.withOpacity(0.12),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => Navigator.pop(context),
                child: const SizedBox(
                  width: 42,
                  height: 42,
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),

          // عنوان صغير في الأعلى.
          const Positioned(
            top: 24,
            left: 20,
            child: Text(
              'مكتبة بصائر',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // غلاف الكتاب.
          Positioned(
            top: 65,
            left: 0,
            right: 0,
            child: Center(
              child: _buildLargeBookCover(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDecorationCircle(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: gold.withOpacity(0.20),
          width: 1.2,
        ),
      ),
    );
  }

  // ═══════════════ غلاف الكتاب ═══════════════

  Widget _buildLargeBookCover() {
    return Container(
      width: 132,
      height: 178,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF285548),
            Color(0xFF102F2B),
          ],
        ),
        border: Border.all(
          color: gold,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: gold.withOpacity(0.75),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.auto_stories_rounded,
              size: 40,
              color: gold,
            ),
            const SizedBox(height: 14),
            Text(
              book.title,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                color: Color(0xFFF4D99D),
                fontSize: 15,
                height: 1.6,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: 34,
              height: 2,
              color: gold,
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════ عنوان الكتاب ومؤلفه ═══════════════

  Widget _buildBookInformation() {
    return Column(
      children: [
        Text(
          book.title,
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          style: const TextStyle(
            fontSize: 25,
            height: 1.5,
            fontWeight: FontWeight.bold,
            color: mainText,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          book.authorName,
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          style: const TextStyle(
            fontSize: 15,
            color: secondaryText,
          ),
        ),
        const SizedBox(height: 17),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 8,
          children: [
            _buildInfoChip(
              icon: Icons.category_outlined,
              label: book.categoryName,
            ),
            if (book.isFeatured)
              _buildInfoChip(
                icon: Icons.star_rounded,
                label: 'كتاب مميز',
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0EC),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFDCE7E0),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: primaryGreen,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: primaryGreen,
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════ وصف الكتاب ═══════════════

  Widget _buildDescription() {
    final description = book.fullDescription.trim().isNotEmpty
        ? book.fullDescription
        : book.description;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'عن الكتاب',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: mainText,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          description,
          textAlign: TextAlign.justify,
          textDirection: TextDirection.rtl,
          style: const TextStyle(
            fontSize: 14,
            height: 1.9,
            color: secondaryText,
          ),
        ),
      ],
    );
  }

  // ═══════════════ المعلومات الأساسية ═══════════════

  Widget _buildMetadata() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: divider),
      ),
      child: Column(
        children: [
          _buildMetadataRow(
            icon: Icons.person_outline_rounded,
            title: 'المؤلف',
            value: book.authorName,
          ),
          const Divider(
            height: 24,
            color: divider,
          ),
          _buildMetadataRow(
            icon: Icons.category_outlined,
            title: 'التصنيف',
            value: book.categoryName,
          ),
          if (book.authorDeathDate != null) ...[
            const Divider(
              height: 24,
              color: divider,
            ),
            _buildMetadataRow(
              icon: Icons.history_edu_rounded,
              title: 'وفاة المؤلف',
              value: book.authorDeathDate!,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMetadataRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F1),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(
            icon,
            size: 19,
            color: primaryGreen,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: secondaryText,
            ),
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: mainText,
            ),
          ),
        ),
      ],
    );
  }

  // ═══════════════ زر القراءة ═══════════════

  Widget _buildReadButton(BuildContext context) {
    return SizedBox(
      height: 55,
      child: ElevatedButton(
        onPressed: () {
          // فتح قارئ PDF عند اختيار كتاب الداء والدواء.
          if (book.id == 'book_al_daa_wad_dawaa') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookReaderPage(
                  bookTitle: book.title,
                  authorName: book.authorName,
                ),
              ),
            );
          } else {
            // بقية الكتب لا تملك ملفات PDF مرتبطة بها حتى الآن.
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'قارئ هذا الكتاب غير متاح حاليًا.',
                  textDirection: TextDirection.rtl,
                ),
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: gold.withOpacity(0.35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.menu_book_rounded,
              size: 22,
            ),
            SizedBox(width: 9),
            Text(
              'ابدأ القراءة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════ زر مكتبتي ═══════════════

  Widget _buildAddToLibraryButton(BuildContext context) {
    return SizedBox(
      height: 52,
      child: OutlinedButton(
        onPressed: () {
          _showComingSoon(context, 'المكتبة الشخصية');
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryGreen,
          side: const BorderSide(
            color: primaryGreen,
            width: 1.2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.bookmark_add_outlined,
              size: 21,
            ),
            SizedBox(width: 9),
            Text(
              'إضافة إلى مكتبتي',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════ محتويات الكتاب ═══════════════

  Widget _buildContentsHeader() {
    return const Row(
      children: [
        Icon(
          Icons.format_list_bulleted_rounded,
          color: primaryGreen,
          size: 21,
        ),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            'محتويات الكتاب',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: mainText,
            ),
          ),
        ),
        Icon(
          Icons.keyboard_arrow_down_rounded,
          color: secondaryText,
        ),
      ],
    );
  }

  Widget _buildContentsPlaceholder() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: divider),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: primaryGreen,
            size: 20,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'ستظهر المقدمة والفصول هنا عند إضافة محتويات الكتاب.',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 12,
                height: 1.7,
                color: secondaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════ رسالة الميزات المستقبلية ═══════════════

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'سيتم تفعيل $feature في مرحلة لاحقة.',
          textDirection: TextDirection.rtl,
        ),
        backgroundColor: darkGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
