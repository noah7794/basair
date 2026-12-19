import 'package:flutter/material.dart';

/// شريط التنقل السفلي لتطبيق بصائر.
/// هذا الملف مسؤول عن شكل الشريط وتحديد القسم النشط.
/// ربط الأزرار بالصفحات سنضيفه عند إنشاء بقية الصفحات.
class BottomNavigation extends StatelessWidget {
  /// رقم القسم المحدد حاليًا.
  /// 0 = الرئيسية، 1 = العلماء، 2 = المكتبة،
  /// 3 = البحث، 4 = محفوظاتي.
  final int currentIndex;

  /// الدالة التي تُستدعى عند الضغط على أحد الأقسام.
  final ValueChanged<int> onTap;

  const BottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  // اللون الأساسي للتطبيق.
  static const Color _primaryColor = Color(0xFF12645F);

  // لون خلفية الشريط.
  static const Color _backgroundColor = Color(0xFFFFFFFF);

  // لون الأيقونات غير المحددة.
  static const Color _inactiveColor = Color(0xFF929A98);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _backgroundColor,

        // تدوير الزوايا العلوية للشريط.
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(22),
        ),

        // ظل خفيف يعطي الشريط مظهرًا أنيقًا.
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          // المسافة الداخلية للشريط.
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),

          child: Row(
            children: [
              _buildItem(
                index: 0,
                icon: Icons.home_rounded,
                label: 'الرئيسية',
              ),
              _buildItem(
                index: 1,
                icon: Icons.people_alt_rounded,
                label: 'العلماء',
              ),
              _buildItem(
                index: 2,
                icon: Icons.menu_book_rounded,
                label: 'المكتبة',
              ),
              _buildItem(
                index: 3,
                icon: Icons.search_rounded,
                label: 'البحث',
              ),
              _buildItem(
                index: 4,
                icon: Icons.bookmark_rounded,
                label: 'محفوظاتي',
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// إنشاء زر واحد في الشريط.
  /// استخدمنا دالة مستقلة لتجنب تكرار الكود.
  Widget _buildItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),

        // شكل الضغط على الزر.
        borderRadius: BorderRadius.circular(16),

        child: AnimatedContainer(
          // مدة الحركة عند تغيير القسم.
          duration: const Duration(milliseconds: 200),

          // المساحة الداخلية لكل زر.
          padding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 2,
          ),

          decoration: BoxDecoration(
            // تمييز القسم النشط بلون أخضر فاتح.
            color: isSelected
                ? _primaryColor.withOpacity(0.10)
                : Colors.transparent,

            borderRadius: BorderRadius.circular(16),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 24,
                color: isSelected ? _primaryColor : _inactiveColor,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? _primaryColor : _inactiveColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
