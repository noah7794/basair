import 'package:flutter/material.dart';

import '../widgets/home_header.dart';
import '../widgets/explore_card.dart';
import '../widgets/categories_section.dart';
import '../widgets/scholar_card.dart';
import '../widgets/bottom_navigation.dart';
import '../../../scholars/presentation/pages/scholars_page.dart';
import '../../../library/presentation/pages/library_page.dart';
import '../../../search/presentation/pages/search_page.dart';
import '../../../favorites/presentation/pages/favorites_page.dart';

/// الصفحة الرئيسية لتطبيق بصائر.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // رقم القسم المحدد حاليًا.
  // في البداية تكون الرئيسية هي القسم النشط.
  int _currentIndex = 0;

  /// التعامل مع الضغط على أزرار الشريط السفلي.
  /// التعامل مع الضغط على أزرار الشريط السفلي.
  void _onNavigationTap(int index) {
    // لا نعيد بناء الصفحة إذا كان القسم محددًا بالفعل.
    if (_currentIndex == index) return;

    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        // محتوى الصفحة الرئيسية.
        body: SafeArea(
          child: _buildCurrentPage(),
        ),

        // الشريط السفلي.
        bottomNavigationBar: BottomNavigation(
          currentIndex: _currentIndex,
          onTap: _onNavigationTap,
        ),
      ),
    );
  }

  /// محتوى الرئيسية مفصول عن بناء الشريط السفلي
  /// حتى يبقى الكود منظمًا وسهل التطوير.
  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: Column(
        children: const [
          HomeHeader(),
          ExploreCard(),
          SizedBox(height: 24),
          CategoriesSection(),
          ScholarCard(),
        ],
      ),
    );
  }

  /// تحديد الصفحة التي تظهر وفق القسم المختار من الشريط السفلي.
  /// تحديد الصفحة التي تظهر وفق القسم المختار من الشريط السفلي.
  Widget _buildCurrentPage() {
    switch (_currentIndex) {
      case 0:
        // الصفحة الرئيسية.
        return _buildHomeContent();

      case 1:
        // صفحة العلماء.
        return const ScholarsPage();

      case 2:
        // صفحة المكتبة.
        return const LibraryPage();

      case 3:
        // صفحة البحث.
        return const SearchPage();

      case 4:
        // صفحة المحفوظات المستقلة.
        return const FavoritesPage();

      default:
        // العودة إلى الرئيسية عند وصول قيمة غير متوقعة.
        return _buildHomeContent();
    }
  }
}
