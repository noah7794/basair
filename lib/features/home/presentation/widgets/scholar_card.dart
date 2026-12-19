import 'package:flutter/material.dart';

import '../../../scholars/domain/models/scholar.dart';
import '../../../scholars/domain/scholar_data.dart';
import '../../../scholars/presentation/pages/scholars_page.dart';
import '../../../scholars/presentation/pages/scholar_details_page.dart';

/// قسم العلماء في الصفحة الرئيسية لتطبيق بصائر.
///
/// يعرض بطاقات العلماء أفقيًا، ويسمح بالانتقال إلى:
/// 1. صفحة جميع العلماء عند الضغط على "المزيد".
/// 2. صفحة تفاصيل العالم عند الضغط على بطاقته.
class ScholarCard extends StatelessWidget {
  const ScholarCard({super.key});

  // اللون الأساسي للقسم.
  static const Color _primaryColor = Color(0xFF12645F);

  // لون النصوص الثانوية.
  static const Color _secondaryTextColor = Color(0xFF827A6D);

  // بيانات العلماء الظاهرة في الصفحة الرئيسية.
  // يجب أن تتطابق المعرفات مع المعرفات الموجودة في scholar_data.dart.
  static const List<_ScholarData> _scholars = [
    _ScholarData(
      id: 'imam_an_nawawi',
      name: 'الإمام النووي',
      specialty: 'الحديث والفقه',
      imagePath: 'assets/images/imam_an_nawawi.png',
      backgroundColor: Color(0xFFDCEBE3),
    ),
    _ScholarData(
      id: 'ibn_taymiyyah',
      name: 'ابن تيمية',
      specialty: 'العقيدة والفقه',
      imagePath: 'assets/images/ibn_taymiyyah.png',
      backgroundColor: Color(0xFFE5E0EF),
    ),
    _ScholarData(
      id: 'ibn_kathir',
      name: 'ابن كثير',
      specialty: 'التفسير والتاريخ',
      imagePath: 'assets/images/ibn_kathir.png',
      backgroundColor: Color(0xFFF0E1D2),
    ),
    _ScholarData(
      id: 'ibn_al_qayyim',
      name: 'ابن القيم',
      specialty: 'العقيدة والتزكية',
      imagePath: 'assets/images/ibn_al_qayyim.png',
      backgroundColor: Color(0xFFDDE8F0),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // عنوان القسم وزر المزيد.
          _buildSectionHeader(context),

          const SizedBox(height: 16),

          // بطاقات العلماء القابلة للتمرير أفقيًا.
          SizedBox(
            height: 205,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _scholars.length,
              separatorBuilder: (context, index) {
                return const SizedBox(width: 12);
              },
              itemBuilder: (context, index) {
                return _buildScholarCard(
                  context,
                  _scholars[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// عنوان القسم وزر الانتقال إلى صفحة جميع العلماء.
  Widget _buildSectionHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          // عنوان القسم.
          const Expanded(
            child: Text(
              'علماء الأمة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF203B38),
              ),
            ),
          ),

          // الانتقال إلى صفحة العلماء عند الضغط على المزيد.
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ScholarsPage(),
                ),
              );
            },
            child: const Text(
              'المزيد',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: _primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// إنشاء بطاقة عالم واحدة.
  Widget _buildScholarCard(
    BuildContext context,
    _ScholarData scholar,
  ) {
    return SizedBox(
      width: 145,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          // الانتقال إلى صفحة تفاصيل العالم عند الضغط على البطاقة.
          onTap: () {
            // البحث عن بيانات العالم باستخدام المعرف.
            final Scholar selectedScholar = initialScholars.firstWhere(
              (item) => item.id == scholar.id,
            );

            // فتح صفحة التفاصيل وتمرير بيانات العالم إليها.
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return ScholarDetailsPage(
                    scholar: selectedScholar,
                  );
                },
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFECE5D7),
                width: 0.8,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x12000000),
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // صورة العالم.
                Expanded(
                  child: Container(
                    width: double.infinity,
                    color: scholar.backgroundColor,
                    child: Image.asset(
                      scholar.imagePath,
                      fit: BoxFit.cover,

                      // تظهر أيقونة بديلة إذا لم يتم العثور على الصورة.
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.person,
                            size: 55,
                            color: _secondaryTextColor,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // اسم العالم وتخصصه.
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 10,
                  ),
                  child: Column(
                    children: [
                      Text(
                        scholar.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF39332A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        scholar.specialty,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11,
                          color: _secondaryTextColor,
                        ),
                      ),
                    ],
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

/// البيانات التي تحتاجها بطاقة العالم في الصفحة الرئيسية.
class _ScholarData {
  final String id;
  final String name;
  final String specialty;
  final String imagePath;
  final Color backgroundColor;

  const _ScholarData({
    required this.id,
    required this.name,
    required this.specialty,
    required this.imagePath,
    required this.backgroundColor,
  });
}
