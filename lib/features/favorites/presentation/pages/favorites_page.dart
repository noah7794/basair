import 'package:flutter/material.dart';

/// الألوان الأساسية لواجهة المحفوظات.
const Color _primaryColor = Color(0xFF12645F);
const Color _goldColor = Color(0xFFC5A45D);
const Color _backgroundColor = Color(0xFFFAF8F2);

/// صفحة العناصر المحفوظة في تطبيق بصائر.
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'محفوظاتي',
          style: TextStyle(
            color: _primaryColor,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // مقدمة الصفحة.
              const Text(
                'كل ما أردت العودة إليه، في مكان واحد.',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF687875),
                ),
              ),

              const SizedBox(height: 28),

              // بطاقة توضيحية للمحفوظات.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: _goldColor.withOpacity(0.35),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _primaryColor.withOpacity(0.06),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: _goldColor.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.bookmark_rounded,
                        size: 38,
                        color: _primaryColor,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'مكتبتك الشخصية تبدأ من هنا',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: _primaryColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'احفظ الكتب والعلماء والمراجع التي تهمك، '
                      'لتتمكن من الوصول إليها بسهولة لاحقًا.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.8,
                        color: Color(0xFF687875),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // عنوان قسم المحفوظات.
              const Text(
                'العناصر المحفوظة',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _primaryColor,
                ),
              ),

              const SizedBox(height: 14),

              // الحالة الحالية: لا توجد عناصر محفوظة بعد.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 28,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.bookmarks_outlined,
                      size: 34,
                      color: _goldColor,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'لا توجد عناصر محفوظة بعد',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: _primaryColor,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'يمكنك إضافة العناصر إلى محفوظاتك عند تصفحها.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF687875),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
