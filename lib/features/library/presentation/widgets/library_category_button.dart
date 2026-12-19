import 'package:flutter/material.dart';

import '../../domain/models/book_category.dart';
import 'library_category_icon.dart';

/// زر تصنيف بتصميم مرتفع قليلًا عن الخلفية.
///
/// يحتوي على:
/// - خلفية ملونة.
/// - أيقونة واضحة.
/// - اسم التصنيف.
/// - ظل ناعم يعطي إحساسًا بالعمق.
/// - حركة بسيطة عند الضغط.
class LibraryCategoryButton extends StatefulWidget {
  final BookCategory category;

  /// هل التصنيف محدد حاليًا؟
  final bool isSelected;

  /// الدالة التي تُستدعى عند الضغط.
  final VoidCallback onTap;

  const LibraryCategoryButton({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<LibraryCategoryButton> createState() => _LibraryCategoryButtonState();
}

class _LibraryCategoryButtonState extends State<LibraryCategoryButton> {
  // ==========================================================
  // إعدادات التصميم
  // غيّر القيم هنا لتعديل حجم الزر ومظهره.
  // ==========================================================

  // عرض الزر.
  static const double _buttonWidth = 108;

  // ارتفاع الزر.
  static const double _buttonHeight = 112;

  // نصف قطر الزوايا.
  static const double _borderRadius = 22;

  // حجم الأيقونة.
  static const double _iconSize = 29;

  // ==========================================================
  // ألوان الهوية البصرية
  // ==========================================================

  static const Color _primaryGreen = Color(0xFF155E63);
  static const Color _gold = Color(0xFFC6A15B);
  static const Color _cream = Color(0xFFFAF8F2);
  static const Color _textColor = Color(0xFF39332A);

  @override
  Widget build(BuildContext context) {
    final bool selected = widget.isSelected;

    return SizedBox(
      width: _buttonWidth,
      height: _buttonHeight,
      child: AnimatedScale(
        // حركة خفيفة عند تحديد التصنيف.
        scale: selected ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 180),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(_borderRadius),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(_borderRadius),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(
                horizontal: 7,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: selected ? _primaryGreen : Colors.white,
                borderRadius: BorderRadius.circular(_borderRadius),
                border: Border.all(
                  color: selected ? _gold : const Color(0xFFECE5D7),
                  width: selected ? 1.5 : 1,
                ),

                // الظل يمنح الزر إحساسًا بالارتفاع.
                boxShadow: [
                  BoxShadow(
                    color: _primaryGreen.withOpacity(
                      selected ? 0.18 : 0.07,
                    ),
                    blurRadius: selected ? 12 : 8,
                    offset: Offset(0, selected ? 5 : 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // مساحة الأيقونة.
                  Container(
                    width: 49,
                    height: 43,
                    decoration: BoxDecoration(
                      color: selected
                          ? Colors.white.withOpacity(0.12)
                          : const Color(0xFFEAF3F0),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      LibraryCategoryIcon.getIcon(
                        widget.category.iconKey,
                      ),
                      size: _iconSize,
                      color: selected ? _gold : _primaryGreen,
                    ),
                  ),

                  const SizedBox(height: 9),

                  // اسم التصنيف.
                  Text(
                    widget.category.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11.5,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : _textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
