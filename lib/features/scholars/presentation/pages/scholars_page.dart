import 'package:flutter/material.dart';

import '../../../../core/theme/basair_colors.dart';
import '../../domain/models/scholar.dart';
import '../../domain/scholar_data.dart';
import '../widgets/scholar_list_card.dart';
import 'scholar_details_page.dart';

/// صفحة قائمة علماء المسلمين.
class ScholarsPage extends StatefulWidget {
  const ScholarsPage({super.key});

  @override
  State<ScholarsPage> createState() => _ScholarsPageState();
}

class _ScholarsPageState extends State<ScholarsPage> {
  // النص الذي يكتبه المستخدم في البحث.
  String searchQuery = '';

  // التخصص المحدد حاليًا.
  String selectedSpecialty = 'الكل';

  // التخصصات التي تظهر في أعلى الصفحة.
  final List<String> specialties = const [
    'الكل',
    'الحديث والفقه',
    'التفسير والتاريخ',
    'العقيدة والفقه',
    'العقيدة والتزكية',
  ];

  // إرجاع العلماء المطابقين للبحث والتصنيف.
  List<Scholar> get filteredScholars {
    return initialScholars.where((scholar) {
      final matchesName = scholar.name.contains(searchQuery.trim());

      final matchesSpecialty =
          selectedSpecialty == 'الكل' || scholar.specialty == selectedSpecialty;

      return matchesName && matchesSpecialty;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final scholars = filteredScholars;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: BasairColors.cream,
        appBar: AppBar(
          backgroundColor: BasairColors.cream,
          foregroundColor: BasairColors.mainText,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'علماء المسلمين',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          children: [
            // مقدمة الصفحة.
            const Text(
              'رحلة في سير العلماء وتراثهم العلمي',
              style: TextStyle(
                color: BasairColors.secondaryText,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 20),

            // مربع البحث.
            TextField(
              textAlign: TextAlign.right,
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'ابحث عن عالم...',
                hintStyle: const TextStyle(
                  color: BasairColors.secondaryText,
                  fontSize: 13,
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: BasairColors.primaryGreen,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(
                    color: BasairColors.divider,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(
                    color: BasairColors.divider,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(
                    color: BasairColors.gold,
                    width: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 22),

            // عنوان التصنيفات.
            const Text(
              'التخصصات العلمية',
              style: TextStyle(
                color: BasairColors.mainText,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // قائمة التخصصات الأفقية.
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: specialties.length,
                separatorBuilder: (context, index) {
                  return const SizedBox(width: 8);
                },
                itemBuilder: (context, index) {
                  final specialty = specialties[index];
                  final isSelected = selectedSpecialty == specialty;

                  return ChoiceChip(
                    label: Text(specialty),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        selectedSpecialty = specialty;
                      });
                    },
                    selectedColor: BasairColors.primaryGreen,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : BasairColors.mainText,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                    side: BorderSide(
                      color: isSelected
                          ? BasairColors.primaryGreen
                          : BasairColors.divider,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    showCheckmark: false,
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // عنوان قائمة العلماء وعدد النتائج.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'العلماء',
                  style: TextStyle(
                    color: BasairColors.mainText,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${scholars.length} علماء',
                  style: const TextStyle(
                    color: BasairColors.secondaryText,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // بطاقات العلماء.
            if (scholars.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Text(
                    'لم نعثر على علماء مطابقين للبحث.',
                    style: TextStyle(
                      color: BasairColors.secondaryText,
                      fontSize: 13,
                    ),
                  ),
                ),
              )
            else
              ...scholars.map((scholar) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: ScholarListCard(
                    scholar: scholar,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return ScholarDetailsPage(
                              scholar: scholar,
                            );
                          },
                        ),
                      );
                    },
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}
