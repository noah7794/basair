import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  // =========================================================
  // الهوية البصرية
  // =========================================================

  static const Color _primaryColor = Color(0xFF12645F);
  static const Color _darkGreen = Color(0xFF174B47);
  static const Color _goldColor = Color(0xFFC5A45D);
  static const Color _backgroundColor = Color(0xFFFAF8F2);
  static const Color _lightGreen = Color(0xFFE8F1EE);
  static const Color _borderColor = Color(0xFFE5ECE8);

  // =========================================================
  // نطاقات البحث
  // =========================================================

  final List<String> _searchScopes = [
    'الكل',
    'القرآن الكريم',
    'الأحاديث',
    'الكتب',
  ];

  final TextEditingController _searchController = TextEditingController();

  final FocusNode _searchFocusNode = FocusNode();

  String _selectedScope = 'الكل';

  bool _isLoading = false;

  String? _validationMessage;

  // =========================================================
  // تنظيف الموارد
  // =========================================================

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  // =========================================================
  // الصفحة الرئيسية
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: _backgroundColor,
        body: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  18,
                  20,
                  30,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      _buildHeader(),
                      const SizedBox(height: 28),
                      _buildSearchField(),
                      if (_validationMessage != null) ...[
                        const SizedBox(height: 8),
                        _buildValidationMessage(),
                      ],
                      const SizedBox(height: 25),
                      _buildScopeSection(),
                      const SizedBox(height: 28),
                      _buildResultsHeader(),
                      const SizedBox(height: 15),
                      _buildResultsContent(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // العنوان
  // =========================================================

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 49,
              height: 49,
              decoration: BoxDecoration(
                color: _lightGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.manage_search_rounded,
                color: _primaryColor,
                size: 29,
              ),
            ),
            const SizedBox(width: 13),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'البحث في بصائر',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: _darkGreen,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'المعرفة الموثقة تبدأ من المصدر',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 35,
              height: 3,
              decoration: BoxDecoration(
                color: _goldColor,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Container(
          height: 1,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                _goldColor.withOpacity(0),
                _goldColor.withOpacity(0.65),
                _goldColor.withOpacity(0),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================
  // حقل البحث
  // =========================================================

  Widget _buildSearchField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: _goldColor.withOpacity(0.55),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: _primaryColor.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 15),
          const Icon(
            Icons.search_rounded,
            color: _primaryColor,
            size: 27,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              textInputAction: TextInputAction.search,
              textDirection: TextDirection.rtl,
              maxLines: 1,
              onChanged: (_) {
                setState(() {
                  _validationMessage = null;
                });
              },
              onSubmitted: (_) => _handleSearch(),
              decoration: InputDecoration(
                hintText: 'اسأل عن آية أو حديث أو مسألة...',
                hintStyle: TextStyle(
                  color: Colors.blueGrey.shade300,
                  fontSize: 13,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 19,
                ),
              ),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _searchController,
            builder: (context, value, child) {
              if (value.text.isEmpty) {
                return const SizedBox(width: 8);
              }

              return IconButton(
                tooltip: 'مسح النص',
                onPressed: () {
                  _searchController.clear();

                  setState(() {
                    _validationMessage = null;
                  });

                  _searchFocusNode.requestFocus();
                },
                icon: const Icon(
                  Icons.close_rounded,
                  color: Colors.blueGrey,
                  size: 21,
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(6),
            child: Material(
              color: _primaryColor,
              borderRadius: BorderRadius.circular(17),
              child: InkWell(
                borderRadius: BorderRadius.circular(17),
                onTap: _handleSearch,
                child: const Padding(
                  padding: EdgeInsets.all(13),
                  child: Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // رسالة التحقق من المدخلات
  // =========================================================

  Widget _buildValidationMessage() {
    return Row(
      children: [
        const Icon(
          Icons.info_outline_rounded,
          size: 17,
          color: Colors.redAccent,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            _validationMessage!,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.redAccent,
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================
  // نطاقات البحث
  // =========================================================

  Widget _buildScopeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.tune_rounded,
              color: _goldColor,
              size: 21,
            ),
            const SizedBox(width: 8),
            const Text(
              'حدود البحث',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: _darkGreen,
              ),
            ),
            const Spacer(),
            Text(
              _selectedScope,
              style: const TextStyle(
                fontSize: 11,
                color: _primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        Text(
          'حدد المصادر التي تريد البحث فيها',
          style: TextStyle(
            fontSize: 12,
            color: Colors.blueGrey.shade500,
          ),
        ),
        const SizedBox(height: 15),
        LayoutBuilder(
          builder: (context, constraints) {
            final double chipWidth = (constraints.maxWidth - 18) / 3;

            return Wrap(
              spacing: 6,
              runSpacing: 9,
              children: _searchScopes.map((scope) {
                final bool isSelected = _selectedScope == scope;

                final double width =
                    scope == 'القرآن الكريم' ? chipWidth + 6 : chipWidth;

                return SizedBox(
                  width: width,
                  child: _buildScopeChip(
                    scope: scope,
                    isSelected: isSelected,
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildScopeChip({
    required String scope,
    required bool isSelected,
  }) {
    return Material(
      color: isSelected ? _primaryColor : Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          setState(() {
            _selectedScope = scope;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(
            horizontal: 6,
            vertical: 13,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: isSelected ? _primaryColor : _goldColor.withOpacity(0.55),
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSelected) ...[
                const Icon(
                  Icons.check_circle_rounded,
                  color: Colors.white,
                  size: 15,
                ),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  scope,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                    color: isSelected ? Colors.white : _primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // عنوان النتائج
  // =========================================================

  Widget _buildResultsHeader() {
    return Row(
      children: [
        Container(
          width: 4,
          height: 25,
          decoration: BoxDecoration(
            color: _goldColor,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'نتائج البحث',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: _lightGreen,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            _selectedScope,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================
  // محتوى النتائج
  // =========================================================

  Widget _buildResultsContent() {
    if (_isLoading) {
      return _buildLoadingState();
    }

    return _buildEmptyState();
  }

  // =========================================================
  // الحالة الفارغة
  // =========================================================

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        20,
        28,
        20,
        30,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: _borderColor),
        boxShadow: [
          BoxShadow(
            color: _primaryColor.withOpacity(0.025),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: _lightGreen,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.manage_search_rounded,
              color: _primaryColor,
              size: 42,
            ),
          ),
          const SizedBox(height: 17),
          const Text(
            'المعرفة تبدأ بسؤال',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            'اكتب سؤالك في الأعلى، وحدد نطاق البحث.\n'
            'ستظهر النتائج هنا مع الأدلة والمراجع.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 1.9,
              color: Colors.blueGrey.shade500,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            height: 1,
            width: 90,
            color: _goldColor.withOpacity(0.45),
          ),
          const SizedBox(height: 14),
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_outlined,
                color: _goldColor,
                size: 18,
              ),
              SizedBox(width: 7),
              Flexible(
                child: Text(
                  'المراجع والمواضع الدقيقة جزء من الإجابة',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: _primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================================================
  // حالة التحميل
  // =========================================================

  Widget _buildLoadingState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 45,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _borderColor),
      ),
      child: const Column(
        children: [
          CircularProgressIndicator(
            color: _primaryColor,
            strokeWidth: 3,
          ),
          SizedBox(height: 20),
          Text(
            'جارٍ البحث في المصادر...',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: _primaryColor,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'نبحث عن الأدلة والمراجع ذات الصلة.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.blueGrey,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // معالجة البحث
  // =========================================================

  void _handleSearch() {
    final String query = _searchController.text.trim();

    if (query.isEmpty) {
      setState(() {
        _validationMessage = 'اكتب سؤالك أولًا حتى نتمكن من البحث.';
      });

      _searchFocusNode.requestFocus();
      return;
    }

    setState(() {
      _validationMessage = null;
    });

    FocusScope.of(context).unfocus();

    // لا يوجد اتصال بمحرك البحث بعد.
    // سنربط هذه النقطة بمحرك البحث الحقيقي لاحقًا.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'تم تجهيز السؤال للبحث ضمن: $_selectedScope',
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: _primaryColor,
      ),
    );
  }
}
