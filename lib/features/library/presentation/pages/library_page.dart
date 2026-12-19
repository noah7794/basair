import 'package:flutter/material.dart';

import '../../domain/models/book.dart';
import '../../domain/models/book_category.dart';
import '../widgets/library_categories.dart';
import '../widgets/library_books_section.dart';

/// الصفحة الرئيسية لمكتبة بصائر.
///
/// تجمع هذه الصفحة:
/// - عنوان المكتبة.
/// - مربع البحث.
/// - تصنيفات الكتب.
/// - قسم عرض الكتب.
///
/// لاحقًا يمكن ربطها بقاعدة بيانات ولوحة مدير المحتوى.
class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  // ─────────────── ألوان الهوية البصرية ───────────────

  static const Color primaryGreen = Color(0xFF155E63);
  static const Color gold = Color(0xFFC6A15B);
  static const Color cream = Color(0xFFFAF8F2);
  static const Color mainText = Color(0xFF39332A);
  static const Color secondaryText = Color(0xFF827A6D);
  static const Color divider = Color(0xFFECE5D7);

  // التصنيف المحدد حاليًا.
  // null تعني عرض جميع الكتب.
  BookCategory? _selectedCategory;

  // النص الذي يكتبه المستخدم في البحث.
  String _searchQuery = '';

  // ─────────────── واجهة الصفحة ───────────────

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: cream,
        body: SafeArea(
          child: Column(
            children: [
              // رأس صفحة المكتبة.
              _buildHeader(),

              // المحتوى القابل للتمرير.
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 22),

                      // وصف مختصر للمكتبة.
                      _buildWelcomeSection(),

                      const SizedBox(height: 20),

                      // البحث عن الكتب.
                      _buildSearchField(),

                      const SizedBox(height: 28),

                      // تصنيفات المكتبة.
                      LibraryCategories(
                        selectedCategoryId: _selectedCategory?.id,
                        onCategorySelected: (category) {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                      ),

                      const SizedBox(height: 28),

                      // الكتب.
                      LibraryBooksSection(
                        selectedCategory: _selectedCategory,
                        searchQuery: _searchQuery,
                        onBookTap: _openBookDetails,
                      ),

                      const SizedBox(height: 30),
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

  // ─────────────── رأس الصفحة ───────────────

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: divider,
            width: 0.8,
          ),
        ),
      ),
      child: Row(
        children: [
          // أيقونة المكتبة.
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: primaryGreen.withOpacity(0.18),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.local_library_rounded,
              color: Colors.white,
              size: 27,
            ),
          ),

          const SizedBox(width: 13),

          // عنوان الصفحة.
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'المكتبة',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: mainText,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'رحلتك إلى المعرفة تبدأ من هنا',
                  style: TextStyle(
                    fontSize: 12,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ),

          // زخرفة ذهبية.
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF9EB),
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: gold.withOpacity(0.45),
              ),
            ),
            child: const Icon(
              Icons.auto_stories_rounded,
              color: gold,
              size: 21,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────── القسم الترحيبي ───────────────

  Widget _buildWelcomeSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFF1B7475),
              Color(0xFF155E63),
            ],
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: primaryGreen.withOpacity(0.16),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            // زخرفة خلفية.
            Positioned(
              left: -8,
              top: -12,
              child: Icon(
                Icons.auto_stories_rounded,
                size: 100,
                color: Colors.white.withOpacity(0.07),
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'بين يديك كنوز المعرفة',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  'اكتشف الكتب العلمية، وتعرّف على '
                  'مصادر المعرفة ومؤلفات العلماء.',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.8,
                    color: Colors.white.withOpacity(0.88),
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: gold,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'اقرأ واكتشف',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────── مربع البحث ───────────────

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,

        // تحديث عبارة البحث عند الكتابة.
        onChanged: (value) {
          setState(() {
            _searchQuery = value.trim().toLowerCase();
          });
        },

        decoration: InputDecoration(
          hintText: 'ابحث عن كتاب أو مؤلف...',
          hintStyle: const TextStyle(
            fontSize: 13,
            color: secondaryText,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: primaryGreen,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: divider),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: divider),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: primaryGreen,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────── فتح تفاصيل الكتاب ───────────────

  void _openBookDetails(Book book) {
    // سنربط هذه الدالة بصفحة تفاصيل الكتاب
    // بعد إنشاء الصفحة في الخطوات القادمة.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'اخترت كتاب: ${book.title}',
          textDirection: TextDirection.rtl,
        ),
        backgroundColor: primaryGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
