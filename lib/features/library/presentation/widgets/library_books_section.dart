import 'package:flutter/material.dart';

import '../../domain/book_data.dart';
import '../../domain/models/book.dart';
import '../../domain/models/book_category.dart';
import 'book_card.dart';
import '../pages/book_details_page.dart';

/// قسم عرض الكتب في مكتبة بصائر.
///
/// يعرض الكتب عموديًا ببطاقات صغيرة.
/// يدعم البحث والتصفية حسب التصنيف.
class LibraryBooksSection extends StatelessWidget {
  final BookCategory? selectedCategory;
  final ValueChanged<Book>? onBookTap;
  final String searchQuery;

  const LibraryBooksSection({
    super.key,
    this.selectedCategory,
    this.onBookTap,
    this.searchQuery = '',
  });

  // ألوان الهوية البصرية.
  static const Color primaryGreen = Color(0xFF155E63);
  static const Color mainText = Color(0xFF39332A);
  static const Color secondaryText = Color(0xFF827A6D);

  @override
  Widget build(BuildContext context) {
    // تجهيز نص البحث.
    final query = searchQuery.trim().toLowerCase();

    // تحديد الكتب التي تنطبق عليها شروط العرض.
    final List<Book> books = initialBooks.where((book) {
      // إخفاء الكتب غير المنشورة.
      if (!book.isPublished) {
        return false;
      }

      // تطبيق التصنيف المختار.
      if (selectedCategory != null && book.categoryId != selectedCategory!.id) {
        return false;
      }

      // عرض جميع الكتب إذا لم يكتب المستخدم شيئًا.
      if (query.isEmpty) {
        return true;
      }

      // البحث في عنوان الكتاب واسم المؤلف.
      final title = book.title.toLowerCase();
      final author = book.authorName.toLowerCase();

      return title.contains(query) || author.contains(query);
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // عنوان القسم وعدد الكتب.
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'الكتب',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: mainText,
                  ),
                ),
              ),
              Text(
                '${books.length} كتب',
                style: const TextStyle(
                  fontSize: 12,
                  color: secondaryText,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // عرض الكتب عموديًا.
        if (books.isEmpty)
          _buildEmptyState()
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                for (int index = 0; index < books.length; index++) ...[
                  BookCard(
                    book: books[index],
                    onTap: () {
                      // الاحتفاظ بإمكانية تنفيذ إجراء إضافي عند الضغط.
                      onBookTap?.call(books[index]);

                      // فتح صفحة تفاصيل الكتاب.
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BookDetailsPage(
                            book: books[index],
                          ),
                        ),
                      );
                    },
                  ),

                  // المسافة بين البطاقات.
                  if (index < books.length - 1) const SizedBox(height: 12),
                ],
              ],
            ),
          ),
      ],
    );
  }

  /// رسالة تظهر عند عدم وجود كتب مطابقة.
  Widget _buildEmptyState() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 25,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFECE5D7),
        ),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.menu_book_rounded,
            size: 34,
            color: primaryGreen,
          ),
          SizedBox(height: 10),
          Text(
            'لا توجد كتب مطابقة',
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: mainText,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'جرّب البحث بكلمات أخرى أو اختر تصنيفًا مختلفًا.',
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontSize: 11,
              color: secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
