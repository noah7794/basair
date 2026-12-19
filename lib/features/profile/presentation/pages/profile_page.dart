import 'package:flutter/material.dart';

import '../../../../core/theme/basair_colors.dart';
import '../widgets/profile_menu_item.dart';

/// صفحة حسابي في تطبيق بصائر.
///
/// تجمع معلومات الحساب والمكتبة الشخصية وتفضيلات التطبيق
/// والمساعدة في صفحة واحدة مستقلة.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BasairColors.cream,

      // الشريط العلوي للصفحة.
      appBar: AppBar(
        backgroundColor: BasairColors.cream,
        foregroundColor: BasairColors.mainText,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'حسابي',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // محتويات الصفحة قابلة للتمرير.
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 30),
          children: [
            // بطاقة الترحيب والحساب.
            _buildAccountCard(),

            const SizedBox(height: 28),

            // القسم الأول.
            _buildSectionTitle('مكتبتي الشخصية'),

            const SizedBox(height: 12),

            _buildMenuGroup([
              ProfileMenuItem(
                icon: Icons.bookmark_outline_rounded,
                title: 'محفوظاتي',
                subtitle: 'الكتب والعناصر التي حفظتها',
                onTap: () => _showComingSoon(context, 'محفوظاتي'),
              ),
              _buildDivider(),
              ProfileMenuItem(
                icon: Icons.history_rounded,
                title: 'سجل القراءة',
                subtitle: 'تابع ما قرأته مؤخرًا',
                onTap: () => _showComingSoon(context, 'سجل القراءة'),
              ),
              _buildDivider(),
              ProfileMenuItem(
                icon: Icons.visibility_outlined,
                title: 'المحتوى الذي شاهدته',
                subtitle: 'ارجع إلى المحتوى الذي تصفحته',
                onTap: () => _showComingSoon(
                  context,
                  'المحتوى الذي شاهدته',
                ),
              ),
            ]),

            const SizedBox(height: 26),

            // القسم الثاني.
            _buildSectionTitle('تفضيلات التطبيق'),

            const SizedBox(height: 12),

            _buildMenuGroup([
              ProfileMenuItem(
                icon: Icons.palette_outlined,
                title: 'المظهر',
                subtitle: 'تخصيص مظهر تطبيق بصائر',
                onTap: () => _showComingSoon(context, 'المظهر'),
              ),
              _buildDivider(),
              ProfileMenuItem(
                icon: Icons.text_fields_rounded,
                title: 'حجم الخط',
                subtitle: 'اختر حجم النص المناسب لك',
                onTap: () => _showComingSoon(context, 'حجم الخط'),
              ),
              _buildDivider(),
              ProfileMenuItem(
                icon: Icons.language_rounded,
                title: 'اللغة',
                subtitle: 'تغيير لغة التطبيق',
                onTap: () => _showComingSoon(context, 'اللغة'),
              ),
              _buildDivider(),
              ProfileMenuItem(
                icon: Icons.notifications_none_rounded,
                title: 'الإشعارات',
                subtitle: 'إدارة التنبيهات والتذكيرات',
                onTap: () => _showComingSoon(context, 'الإشعارات'),
              ),
            ]),

            const SizedBox(height: 26),

            // القسم الثالث.
            _buildSectionTitle('الدعم والمعلومات'),

            const SizedBox(height: 12),

            _buildMenuGroup([
              ProfileMenuItem(
                icon: Icons.help_outline_rounded,
                title: 'المساعدة',
                subtitle: 'إرشادات استخدام التطبيق',
                onTap: () => _showComingSoon(context, 'المساعدة'),
              ),
              _buildDivider(),
              ProfileMenuItem(
                icon: Icons.chat_bubble_outline_rounded,
                title: 'تواصل معنا',
                subtitle: 'أرسل اقتراحاتك أو استفساراتك',
                onTap: () => _showComingSoon(context, 'تواصل معنا'),
              ),
              _buildDivider(),
              ProfileMenuItem(
                icon: Icons.info_outline_rounded,
                title: 'حول بصائر',
                subtitle: 'معلومات عن التطبيق وإصداره',
                onTap: () => _showComingSoon(context, 'حول بصائر'),
              ),
            ]),

            const SizedBox(height: 28),

            // زر الحساب.
            _buildLoginButton(context),
          ],
        ),
      ),
    );
  }

  /// بطاقة الترحيب بالحساب.
  Widget _buildAccountCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            BasairColors.primaryGreen,
            Color(0xFF10494D),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: BasairColors.gold.withOpacity(0.8),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: BasairColors.primaryGreen.withOpacity(0.12),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // صورة رمزية مؤقتة للحساب.
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.12),
              border: Border.all(
                color: BasairColors.lightGold,
                width: 1.5,
              ),
            ),
            child: const Icon(
              Icons.person_rounded,
              size: 36,
              color: BasairColors.lightGold,
            ),
          ),

          const SizedBox(width: 15),

          // نصوص بطاقة الحساب.
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أهلًا بك في بصائر',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'اجعل رحلتك المعرفية أكثر تنظيمًا',
                  style: TextStyle(
                    color: Color(0xFFE7D3A2),
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// عنوان المجموعة.
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        title,
        style: const TextStyle(
          color: BasairColors.mainText,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// يجمع عناصر القائمة في بطاقة واحدة.
  Widget _buildMenuGroup(List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: BasairColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: BasairColors.divider,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Column(
          children: items,
        ),
      ),
    );
  }

  /// خط فاصل خفيف بين عناصر المجموعة.
  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsetsDirectional.only(start: 72),
      child: Divider(
        height: 1,
        thickness: 0.7,
        color: BasairColors.divider,
      ),
    );
  }

  /// زر تسجيل الدخول أو إنشاء الحساب.
  Widget _buildLoginButton(BuildContext context) {
    return SizedBox(
      height: 54,
      child: OutlinedButton.icon(
        onPressed: () {
          _showComingSoon(context, 'تسجيل الدخول وإنشاء الحساب');
        },
        icon: const Icon(Icons.login_rounded),
        label: const Text('تسجيل الدخول أو إنشاء حساب'),
        style: OutlinedButton.styleFrom(
          foregroundColor: BasairColors.primaryGreen,
          side: const BorderSide(
            color: BasairColors.gold,
            width: 1.3,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  /// رسالة مؤقتة إلى أن ننشئ الوظيفة الفعلية.
  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('سنضيف وظيفة "$feature" في مرحلة لاحقة.'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: BasairColors.primaryGreen,
      ),
    );
  }
}
