import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

/// صفحة قراءة الكتب في تطبيق بصائر.
///
/// تعرض ملف PDF الأصلي مع:
/// - إطار ذهبي أنيق حول الكتاب.
/// - ألوان متناسقة مع هوية بصائر.
/// - رقم الصفحة الحالية.
/// - أزرار للتنقل بين الصفحات.
/// - إمكانية التكبير والتصغير.
class BookReaderPage extends StatefulWidget {
  final String bookTitle;
  final String authorName;

  const BookReaderPage({
    super.key,
    this.bookTitle = 'الداء والدواء',
    this.authorName = 'ابن قيم الجوزية',
  });

  @override
  State<BookReaderPage> createState() => _BookReaderPageState();
}

class _BookReaderPageState extends State<BookReaderPage> {
  // ═══════════════ ألوان هوية بصائر ═══════════════

  static const Color primaryGreen = Color(0xFF155E63);
  static const Color darkGreen = Color(0xFF103F42);
  static const Color gold = Color(0xFFC6A15B);
  static const Color lightGold = Color(0xFFE7D3A2);
  static const Color cream = Color(0xFFFAF8F2);
  static const Color mainText = Color(0xFF39332A);

  // متحكم ملف PDF.
  late final PdfControllerPinch _pdfController;

  // رقم الصفحة الحالية.
  int _currentPage = 1;

  // العدد الإجمالي للصفحات.
  int _totalPages = 0;

  // حالة تحميل الكتاب.
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    // تحميل ملف الكتاب من أصول التطبيق.
    _pdfController = PdfControllerPinch(
      document: PdfDocument.openAsset(
        'assets/books/al_daa_wad_dawaa.pdf',
      ),
    );
  }

  @override
  void dispose() {
    // تحرير موارد ملف PDF عند مغادرة الصفحة.
    _pdfController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: cream,
        body: SafeArea(
          child: Column(
            children: [
              // رأس الصفحة الفاخر.
              _buildHeader(),

              // معلومات الصفحة الحالية.
              _buildPageInformation(),

              // مساحة عرض الكتاب.
              Expanded(
                child: _buildPdfViewer(),
              ),

              // شريط التنقل السفلي.
              _buildBottomControls(),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════ رأس الصفحة ═══════════════

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            darkGreen,
            primaryGreen,
            Color(0xFF24766D),
          ],
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x33103F42),
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // زر الرجوع.
              _buildHeaderIcon(
                icon: Icons.arrow_forward_rounded,
                onTap: () => Navigator.pop(context),
              ),

              const SizedBox(width: 12),

              // عنوان الكتاب واسم المؤلف.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.bookTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'تأليف ${widget.authorName}',
                      style: const TextStyle(
                        color: lightGold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // أيقونة الكتاب.
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: gold.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: lightGold.withOpacity(0.7),
                    width: 1.2,
                  ),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: lightGold,
                  size: 25,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // شريط زخرفي ذهبي.
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 1,
                  color: lightGold.withOpacity(0.35),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Icon(
                  Icons.auto_awesome,
                  color: lightGold,
                  size: 17,
                ),
              ),
              Expanded(
                child: Container(
                  height: 1,
                  color: lightGold.withOpacity(0.35),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          const Text(
            'رحلتك مع المعرفة تبدأ من هنا',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white.withOpacity(0.12),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(
            icon,
            color: Colors.white,
            size: 23,
          ),
        ),
      ),
    );
  }

  // ═══════════════ معلومات الصفحة ═══════════════

  Widget _buildPageInformation() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
      child: Row(
        children: [
          const Icon(
            Icons.auto_stories_rounded,
            color: primaryGreen,
            size: 21,
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'صفحات الكتاب',
              style: TextStyle(
                color: mainText,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: gold.withOpacity(0.65),
              ),
              boxShadow: [
                BoxShadow(
                  color: gold.withOpacity(0.10),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Text(
              _totalPages == 0
                  ? 'جارٍ التحميل...'
                  : '$_currentPage / $_totalPages',
              style: const TextStyle(
                color: primaryGreen,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════ عارض PDF ═══════════════

  Widget _buildPdfViewer() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.all(5),

      // الإطار الخارجي الذهبي.
      decoration: BoxDecoration(
        color: const Color(0xFFF0E2C4),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: gold,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: darkGreen.withOpacity(0.12),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Container(
        padding: const EdgeInsets.all(3),

        // الإطار الداخلي.
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: lightGold,
            width: 1,
          ),
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            children: [
              // عرض صفحات PDF الأصلية.
              PdfViewPinch(
                controller: _pdfController,
                scrollDirection: Axis.vertical,

                onDocumentLoaded: (document) {
                  if (!mounted) return;

                  setState(() {
                    _totalPages = document.pagesCount;
                    _isLoading = false;
                  });
                },

                onPageChanged: (page) {
                  if (!mounted) return;

                  setState(() {
                    _currentPage = page;
                  });
                },

                // إظهار رسالة مناسبة عند تعذر تحميل الملف.
                onDocumentError: (error) {
                  if (!mounted) return;

                  setState(() {
                    _isLoading = false;
                  });
                },
              ),

              // مؤشر التحميل.
              if (_isLoading)
                Positioned.fill(
                  child: Container(
                    color: Colors.white,
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(
                            color: primaryGreen,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'جارٍ تجهيز صفحات الكتاب...',
                            style: TextStyle(
                              color: primaryGreen,
                              fontSize: 13,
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
      ),
    );
  }

  // ═══════════════ أدوات التنقل ═══════════════

  Widget _buildBottomControls() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(25),
        ),
        border: Border(
          top: BorderSide(
            color: gold.withOpacity(0.45),
            width: 1.3,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: darkGreen.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          // الصفحة السابقة.
          _buildNavigationButton(
            icon: Icons.arrow_forward_rounded,
            label: 'السابقة',
            enabled: _currentPage > 1,
            onTap: () {
              if (_currentPage > 1) {
                _pdfController.previousPage(
                  curve: Curves.easeInOut,
                  duration: const Duration(milliseconds: 250),
                );
              }
            },
          ),

          const SizedBox(width: 10),

          // مؤشر القراءة.
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    darkGreen,
                    primaryGreen,
                  ],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text(
                  _totalPages == 0 ? 'بصائر' : 'الصفحة $_currentPage',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),

          // الصفحة التالية.
          _buildNavigationButton(
            icon: Icons.arrow_back_rounded,
            label: 'التالية',
            enabled: _totalPages > 0 && _currentPage < _totalPages,
            onTap: () {
              if (_totalPages > 0 && _currentPage < _totalPages) {
                _pdfController.nextPage(
                  curve: Curves.easeInOut,
                  duration: const Duration(milliseconds: 250),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButton({
    required IconData icon,
    required String label,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 48,
      child: OutlinedButton(
        onPressed: enabled ? onTap : null,
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryGreen,
          disabledForegroundColor: Colors.grey.shade400,
          side: BorderSide(
            color: enabled ? gold : Colors.grey.shade300,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 17),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
