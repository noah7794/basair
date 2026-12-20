import 'package:flutter/material.dart';

import '../../domain/models/explore_item.dart';
import '../../../quran/presentation/pages/quran_page.dart';

/// بطاقة استكشاف تفاعلية تعرض أقسام بصائر الأربعة.
///
/// مسؤوليات هذا الصنف:
/// 1. إدارة القسم الحالي.
/// 2. الانتقال بين الأقسام.
/// 3. عرض مؤشرات الصفحات.
/// 4. تحرير موارد التحكم عند التخلص من الواجهة.
class ExploreCard extends StatefulWidget {
  const ExploreCard({super.key});

  @override
  State<ExploreCard> createState() => _ExploreCardState();
}

class _ExploreCardState extends State<ExploreCard> {
  // ألوان الهوية البصرية للتطبيق.
  static const Color _primaryColor = Color(0xFF087F80);
  static const Color _goldColor = Color(0xFFE4C783);

  // ارتفاع البطاقة نفسها، دون احتساب المؤشرات الموجودة أسفلها.
  static const double _cardHeight = 135;

  // يتحكم في الانتقال بين صفحات البطاقة.
  final PageController _pageController = PageController();

  // يخزن رقم القسم المعروض حاليًا.
  int _currentIndex = 0;

  // بيانات الأقسام الأربعة.
  //
  // يمكن إضافة قسم جديد هنا دون إعادة كتابة تصميم البطاقة.
  static const List<ExploreItem> _items = [
    ExploreItem(
      title: 'القرآن الكريم',
      subtitle: 'نورٌ يهدي القلوب',
      description: 'تدبّر الآيات واكتشف معاني كتاب الله.',
      buttonText: 'استكشف الآن',
      icon: Icons.menu_book_rounded,
      backgroundColor: Color(0xFF073B3B),
      imagePath: 'assets/images/quran_card.png',
    ),
    ExploreItem(
      title: 'الحديث الشريف',
      subtitle: 'من هدي النبوة',
      description: 'تعرّف على الأحاديث النبوية ومصادرها.',
      buttonText: ' التالي',
      icon: Icons.auto_stories_rounded,
      backgroundColor: Color(0xFF153F57),
      imagePath: 'assets/images/hadith_card.png',
    ),
    ExploreItem(
      title: 'تفسير القرآن',
      subtitle: 'تدبّرٌ وفهم',
      description: 'اكتشف معاني الآيات وأقوال المفسرين.',
      buttonText: 'التالي ',
      icon: Icons.lightbulb_outline_rounded,
      backgroundColor: Color(0xFF205C4C),
      imagePath: 'assets/images/tafsir_card.png',
    ),
    ExploreItem(
      title: 'أعلام الإسلام',
      subtitle: 'علماء تركوا أثرًا',
      description: 'تعرّف على العلماء وكتبهم ومؤلفاتهم.',
      buttonText: 'التالي ',
      icon: Icons.account_balance_rounded,
      backgroundColor: Color(0xFF55452D),
      imagePath: 'assets/images/scholars_card.png',
    ),
  ];

  /// ينتقل إلى القسم التالي مع إعادة البدء بعد آخر قسم.
  void _showNextCard() {
    if (!_pageController.hasClients) {
      return;
    }

    final int nextIndex = (_currentIndex + 1) % _items.length;

    _pageController.animateToPage(
      nextIndex,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    // تحرير المتحكم لتجنب الاحتفاظ بموارد لم تعد مستخدمة.
    _pageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // مساحة ثابتة تمنع تغيّر ارتفاع الصفحة عند تبديل الأقسام.
        SizedBox(
          height: _cardHeight,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _items.length,

            // تحديث المؤشرات عند السحب أو الانتقال إلى صفحة أخرى.
            onPageChanged: (int index) {
              setState(() {
                _currentIndex = index;
              });
            },

            // بناء البطاقة المطلوبة فقط عند الحاجة إليها.
            itemBuilder: (BuildContext context, int index) {
              return _ExploreBanner(
                item: _items[index],
                onExplore: () {
                  if (index == 0) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QuranPage(),
                      ),
                    );
                  } else {
                    _showNextCard();
                  }
                },
                primaryColor: _primaryColor,
                goldColor: _goldColor,
                currentIndex: _currentIndex,
              );
            },
          ),
        ),
      ],
    );
  }
}

/// مسؤول عن رسم بطاقة القسم الواحد.
///
/// فصل هذا الجزء عن ExploreCard يجعل تصميم البطاقة أسهل في الصيانة.
class _ExploreBanner extends StatelessWidget {
  const _ExploreBanner({
    required this.item,
    required this.onExplore,
    required this.primaryColor,
    required this.goldColor,
    required this.currentIndex,
  });
  final int currentIndex;
  final ExploreItem item;
  final VoidCallback onExplore;
  final Color primaryColor;
  final Color goldColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      // تحديد الهوامش الخارجية للبطاقة.
      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: ClipRRect(
        // تدوير زوايا البطاقة وقص محتوياتها داخل الحدود.
        borderRadius: BorderRadius.circular(25),

        child: Stack(
          fit: StackFit.expand,
          children: [
            // الخلفية: صورة للقسم إذا توفرت، وإلا تدرج لوني.
            _buildBackground(),

            // طبقة داكنة خفيفة لتحسين وضوح النص فوق الصورة.
            _buildOverlay(),

            // توزيع محتويات البطاقة فوق الخلفية.
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              child: Row(
                children: [
                  // الجزء الأيسر مخصص للصورة أو الأيقونة.
                  Expanded(
                    flex: 0,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: item.imagePath == null
                          ? Icon(
                              item.icon,
                              size: 62,
                              color: goldColor,
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // الجزء الأيمن مخصص للنصوص والزر.
                  //
                  // Alignment.centerRight يحدد موضع مجموعة المحتوى
                  // داخل المساحة المخصصة لها.
                  Expanded(
                    flex: 10,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Directionality(
                        // فرض اتجاه عربي من اليمين إلى اليسار.
                        textDirection: TextDirection.rtl,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // عنوان القسم.
                            SizedBox(
                              width: double.infinity,
                              child: Text(
                                item.title,
                                textAlign: TextAlign.right,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            const SizedBox(height: 5),

                            // العبارة التعريفية.
                            SizedBox(
                              width: double.infinity,
                              child: Text(
                                item.subtitle,
                                textAlign: TextAlign.right,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xFFE6D6AC),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),

                            const SizedBox(height: 5),

                            // وصف مختصر لا يتجاوز سطرين.
                            SizedBox(
                              width: double.infinity,
                              child: Text(
                                item.description,
                                textAlign: TextAlign.right,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  height: 1.3,
                                ),
                              ),
                            ),

                            const SizedBox(height: 9),

                            // زر الاستكشاف، بمحاذاة يمين مجموعة المحتوى.
                            Align(
                              alignment: Alignment.centerRight,
                              child: ElevatedButton(
                                onPressed: onExplore,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 13,
                                  ),
                                  minimumSize: const Size(0, 38),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: VisualDensity.compact,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // نص الزر.
                                    Text(
                                      item.buttonText,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(width: 4),

                                    // سهم يشير إلى اتجاه القراءة العربية.
                                    const Icon(
                                      Icons.arrow_right_rounded,
                                      size: 25,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // مؤشرات الأقسام داخل البطاقة، بالقرب من الحافة السفلية.
            Positioned(
              bottom: 2,
              left: 0,
              right: 20,
              child: IgnorePointer(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _ExploreCardState._items.length,
                    (int index) {
                      final bool isSelected = index == currentIndex;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isSelected ? 16 : 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF087F80)
                              : Colors.white.withOpacity(0.65),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// يبني خلفية البطاقة.
  ///
  /// إذا كان للقسم مسار صورة، تظهر الصورة.
  /// وإلا نستخدم تدرجًا لونيًا دون الحاجة إلى ملف صورة.
  Widget _buildBackground() {
    final String? imagePath = item.imagePath;

    if (imagePath != null) {
      return Image.asset(
        imagePath,
        fit: BoxFit.cover,
        alignment: Alignment.center,
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            item.backgroundColor,
            Color.lerp(
              item.backgroundColor,
              Colors.black,
              0.40,
            )!,
          ],
        ),
      ),
    );
  }

  /// يضيف طبقة تدرج داكن فوق الخلفية.
  ///
  /// لا يغير الصورة الأصلية، بل يحسن تباين النصوص فوقها.
  Widget _buildOverlay() {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [
            Colors.black.withOpacity(0.42),
            Colors.black.withOpacity(0.04),
          ],
        ),
      ),
    );
  }
}
