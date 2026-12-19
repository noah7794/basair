import 'package:flutter/material.dart';

import '../../domain/models/book.dart';

/// بطاقة كتاب صغيرة بتصميم أفقي لمكتبة بصائر.
class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback? onTap;

  const BookCard({
    super.key,
    required this.book,
    this.onTap,
  });

  // ═════════ إعدادات الحجم ═════════

  // ارتفاع البطاقة.
  static const double cardHeight = 108;

  // المسافة بين طرف البطاقة وغلاف الكتاب.
  static const double horizontalPadding = 12;

  // عرض غلاف الكتاب.
  static const double coverWidth = 66;

  // ارتفاع غلاف الكتاب.
  static const double coverHeight = 86;

  // تدوير زوايا البطاقة.
  static const double cardRadius = 17;

  // ═════════ ألوان بصائر ═════════

  static const Color primaryGreen = Color(0xFF155E63);
  static const Color gold = Color(0xFFC6A15B);
  static const Color mainText = Color(0xFF39332A);
  static const Color secondaryText = Color(0xFF827A6D);
  static const Color divider = Color(0xFFECE5D7);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: cardHeight,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(cardRadius),
        elevation: 1.5,
        shadowColor: primaryGreen.withOpacity(0.09),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 10,
            ),
            child: Row(
              textDirection: TextDirection.rtl,
              children: [
                // ───── غلاف الكتاب على اليمين ─────
                _buildCover(),

                const SizedBox(width: 12),

                // ───── معلومات الكتاب في الوسط ─────
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // عنوان الكتاب.
                      Text(
                        book.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: mainText,
                        ),
                      ),

                      const SizedBox(height: 7),

                      // اسم المؤلف.
                      Text(
                        book.authorName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontSize: 11,
                          color: secondaryText,
                        ),
                      ),

                      const SizedBox(height: 7),

                      // تصنيف الكتاب.
                      Row(
                        children: [
                          const Icon(
                            Icons.menu_book_rounded,
                            size: 12,
                            color: gold,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              book.categoryName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textDirection: TextDirection.rtl,
                              style: const TextStyle(
                                fontSize: 10,
                                color: primaryGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 5),

                // ───── سهم فتح التفاصيل على اليسار ─────
                const Icon(
                  Icons.chevron_left_rounded,
                  size: 23,
                  color: primaryGreen,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// غلاف تجريبي صغير للكتاب.
  ///
  /// نستطيع استبداله بصورة الغلاف الحقيقية لاحقًا.
  Widget _buildCover() {
    return Container(
      width: coverWidth,
      height: coverHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF234F43),
            Color(0xFF102F2B),
          ],
        ),
        border: Border.all(
          color: gold.withOpacity(0.7),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 3,
            offset: const Offset(1, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            border: Border.all(
              color: gold.withOpacity(0.55),
              width: 0.7,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.auto_stories_rounded,
                size: 22,
                color: gold,
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Text(
                  book.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontSize: 8,
                    height: 1.4,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
