import 'package:flutter/material.dart';

import '../../domain/book_category_data.dart';
import '../../domain/models/book_category.dart';
import 'library_category_button.dart';

/// قسم تصنيفات المكتبة.
///
/// مسؤوليات هذا الملف:
/// 1. عرض تصنيفات المكتبة أفقيًا.
/// 2. ترتيب التصنيفات حسب sortOrder.
/// 3. تمييز التصنيف المحدد.
/// 4. إبلاغ الصفحة الرئيسية للمكتبة بالتصنيف المختار.
class LibraryCategories extends StatelessWidget {
  /// معرف التصنيف المحدد حاليًا.
  ///
  /// القيمة null تعني أن المستخدم يعرض جميع الكتب.
  final String? selectedCategoryId;

  /// تُستدعى عند اختيار تصنيف.
  final ValueChanged<BookCategory?> onCategorySelected;

  const LibraryCategories({
    super.key,
    required this.selectedCategoryId,
    required this.onCategorySelected,
  });

  // ==========================================================
  // إعدادات التصميم
  // ==========================================================

  static const double _sectionTitleFontSize = 17;
  static const double _titleSpacing = 14;
  static const double _buttonSpacing = 12;
  static const double _horizontalPadding = 18;
  static const double _listHeight = 128;

  // ألوان هوية بصائر.
  static const Color _primaryGreen = Color(0xFF155E63);
  static const Color _titleColor = Color(0xFF203B38);

  @override
  Widget build(BuildContext context) {
    // إظهار التصنيفات المرئية فقط، وترتيبها حسب رقم الترتيب.
    final List<BookCategory> categories = initialBookCategories
        .where((category) => category.isVisible)
        .toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // عنوان القسم.
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: _horizontalPadding,
          ),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  color: _primaryGreen,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Text(
                  'تصفّح حسب التصنيف',
                  style: TextStyle(
                    fontSize: _sectionTitleFontSize,
                    fontWeight: FontWeight.w800,
                    color: _titleColor,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: _titleSpacing),

        // قائمة التصنيفات الأفقية.
        SizedBox(
          height: _listHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: _horizontalPadding,
              vertical: 4,
            ),
            itemCount: categories.length + 1,
            separatorBuilder: (context, index) {
              return const SizedBox(width: _buttonSpacing);
            },
            itemBuilder: (context, index) {
              // أول زر يعرض جميع الكتب.
              if (index == 0) {
                return _buildAllBooksButton();
              }

              final BookCategory category = categories[index - 1];

              return LibraryCategoryButton(
                category: category,
                isSelected: selectedCategoryId == category.id,
                onTap: () {
                  // إذا كان التصنيف محددًا بالفعل،
                  // فإن الضغط عليه يعيد عرض جميع الكتب.
                  if (selectedCategoryId == category.id) {
                    onCategorySelected(null);
                  } else {
                    onCategorySelected(category);
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }

  /// زر عرض جميع الكتب.
  ///
  /// نستخدمه لتسهيل العودة إلى القائمة الكاملة
  /// بعد اختيار تصنيف محدد.
  Widget _buildAllBooksButton() {
    final bool isSelected = selectedCategoryId == null;

    return SizedBox(
      width: 108,
      height: 112,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          onTap: () => onCategorySelected(null),
          borderRadius: BorderRadius.circular(22),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(
              horizontal: 7,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: isSelected ? _primaryGreen : Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFFC6A15B)
                    : const Color(0xFFECE5D7),
                width: isSelected ? 1.5 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: _primaryGreen.withOpacity(
                    isSelected ? 0.18 : 0.07,
                  ),
                  blurRadius: isSelected ? 12 : 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 49,
                  height: 43,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white.withOpacity(0.12)
                        : const Color(0xFFEAF3F0),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    Icons.apps_rounded,
                    size: 29,
                    color: isSelected ? const Color(0xFFC6A15B) : _primaryGreen,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  'جميع الكتب',
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : const Color(0xFF39332A),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
