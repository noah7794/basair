import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../../../../core/theme/basair_colors.dart';
import '../../domain/quran_repository.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key, this.initialSurah = 1});
  final int initialSurah;

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  final repository = QuranRepository.instance;
  late Future<void> _loadFuture;

  @override
  void initState() {
    super.initState();
    _loadFuture = repository.load();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: BasairColors.cream,
        appBar: AppBar(
          backgroundColor: BasairColors.cream,
          foregroundColor: BasairColors.mainText,
          elevation: 0,
          centerTitle: true,
          title: const Text('القرآن الكريم',
              style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            IconButton(
              tooltip: 'البحث في القرآن',
              icon: const Icon(Icons.search_rounded),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuranSearchPage()),
              ),
            ),
          ],
        ),
        body: FutureBuilder<void>(
          future: _loadFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                  child: Text('تعذر تحميل بيانات القرآن: ${snapshot.error}'));
            }
            return _SurahIndex(repository: repository);
          },
        ),
      ),
    );
  }
}

class _SurahIndex extends StatelessWidget {
  const _SurahIndex({required this.repository});
  final QuranRepository repository;

  @override
  Widget build(BuildContext context) {
    final last = repository.lastReading;
    QuranAyah? lastAyah;
    if (last != null) {
      for (final ayah in repository.ayahs) {
        if (ayah.id == last) {
          lastAyah = ayah;
          break;
        }
      }
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        _QuranIntro(repository: repository, lastAyah: lastAyah),
        const SizedBox(height: 18),
        const Text('فهرس السور',
            style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: BasairColors.mainText)),
        const SizedBox(height: 10),
        ...repository.surahs.map((surah) => Card(
              elevation: 0,
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(17),
                  side: const BorderSide(color: BasairColors.divider)),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFE5F2EF),
                  foregroundColor: BasairColors.primaryGreen,
                  child: Text('${surah.number}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                title: Text(surah.name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                    '${surah.ayahCount} آيات · ${surah.revelation == 'makki' ? 'مكية' : 'مدنية'}'),
                trailing: const Icon(Icons.chevron_left_rounded,
                    color: BasairColors.gold),
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            QuranReaderPage(surahNumber: surah.number))),
              ),
            )),
      ],
    );
  }
}

class _QuranIntro extends StatelessWidget {
  const _QuranIntro({required this.repository, required this.lastAyah});
  final QuranRepository repository;
  final QuranAyah? lastAyah;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [Color(0xFF073B3B), Color(0xFF155E63)]),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
              color: Color(0x22073B3B), blurRadius: 16, offset: Offset(0, 8))
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('مصحف بصائر',
            style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        const Text('حفص عن عاصم · نص موثق من Quran.ws',
            style: TextStyle(color: Color(0xFFE7D3A2), fontSize: 12)),
        const SizedBox(height: 16),
        Row(children: [
          _Stat(label: 'سورة', value: '${repository.surahs.length}'),
          _Stat(label: 'آية', value: '${repository.ayahs.length}'),
          _Stat(label: 'جزء', value: '٣٠'),
        ]),
        if (lastAyah != null) ...[
          const SizedBox(height: 15),
          FilledButton.icon(
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => QuranReaderPage(
                        surahNumber: lastAyah!.surah,
                        initialAyah: lastAyah!.ayah))),
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text('متابعة القراءة · ${lastAyah!.id}'),
            style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFC6A15B),
                foregroundColor: Colors.white),
          ),
        ],
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Expanded(
          child: Column(children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        Text(label,
            style: const TextStyle(color: Color(0xFFD5E4DF), fontSize: 11))
      ]));
}

class QuranReaderPage extends StatefulWidget {
  const QuranReaderPage(
      {super.key, required this.surahNumber, this.initialAyah = 1});
  final int surahNumber;
  final int initialAyah;
  @override
  State<QuranReaderPage> createState() => _QuranReaderPageState();
}

class _QuranReaderPageState extends State<QuranReaderPage> {
  final repository = QuranRepository.instance;
  QuranReciter? reciter;
  final player = AudioPlayer();
  double fontSize = 25;

  @override
  void initState() {
    super.initState();
    reciter = repository.reciters.isEmpty ? null : repository.reciters.first;
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  Future<void> _play(QuranAyah ayah) async {
    if (reciter == null) return;
    try {
      await player.setUrl(repository.audioUrl(reciter!, ayah));
      await player.play();
    } catch (_) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('تعذر تشغيل التلاوة من المصدر الخارجي')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final surah = repository.surah(widget.surahNumber);
    final ayahs = repository.ayahsOf(widget.surahNumber);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: BasairColors.cream,
        appBar: AppBar(
          backgroundColor: BasairColors.cream,
          foregroundColor: BasairColors.mainText,
          elevation: 0,
          title: Text('سورة ${surah.name}',
              style: const TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            PopupMenuButton<double>(
              icon: const Icon(Icons.text_fields_rounded),
              onSelected: (value) => setState(() => fontSize = value),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 21, child: Text('نص صغير')),
                PopupMenuItem(value: 25, child: Text('نص متوسط')),
                PopupMenuItem(value: 30, child: Text('نص كبير'))
              ],
            ),
          ],
        ),
        body: ListView.builder(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 32),
          itemCount: ayahs.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) return _ReaderHeader(surah: surah);
            final ayah = ayahs[index - 1];
            return _AyahCard(
              ayah: ayah,
              fontSize: fontSize,
              isBookmarked: repository.bookmarks.contains(ayah.id),
              onPlay: () => _play(ayah),
              onBookmark: () async {
                await repository.toggleBookmark(ayah);
                setState(() {});
              },
              onRemember: () async {
                await repository.remember(ayah);
                if (mounted) setState(() {});
              },
              onTafsir: () => _showTafsir(context, ayah),
            );
          },
        ),
      ),
    );
  }

  void _showTafsir(BuildContext context, QuranAyah ayah) {
    final explanation =
        repository.tafsirFor(ayah)?.text ?? 'لا يتوفر التفسير لهذه الآية.';
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (_) => Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('تفسير الآية ${ayah.id}',
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text(explanation,
                          style: const TextStyle(fontSize: 16, height: 1.8)),
                      const SizedBox(height: 12),
                      const Text('المصدر: التفسير الميسر · QuranEnc.com',
                          style: TextStyle(
                              color: BasairColors.secondaryText, fontSize: 11))
                    ]))));
  }
}

class _ReaderHeader extends StatelessWidget {
  const _ReaderHeader({required this.surah});
  final QuranSurah surah;
  @override
  Widget build(BuildContext context) => Column(children: [
        Text('بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
            style: const TextStyle(
                fontSize: 21,
                color: BasairColors.gold,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(
            '${surah.ayahCount} آيات · ${surah.revelation == 'makki' ? 'مكية' : 'مدنية'}',
            style: const TextStyle(color: BasairColors.secondaryText)),
        const SizedBox(height: 15),
      ]);
}

class _AyahCard extends StatelessWidget {
  const _AyahCard(
      {required this.ayah,
      required this.fontSize,
      required this.isBookmarked,
      required this.onPlay,
      required this.onBookmark,
      required this.onRemember,
      required this.onTafsir});
  final QuranAyah ayah;
  final double fontSize;
  final bool isBookmarked;
  final VoidCallback onPlay;
  final VoidCallback onBookmark;
  final VoidCallback onRemember;
  final VoidCallback onTafsir;
  @override
  Widget build(BuildContext context) => Card(
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 12),
        color: Colors.white,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(19),
            side: const BorderSide(color: BasairColors.divider)),
        child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(children: [
                    Text('${ayah.ayah}',
                        style: const TextStyle(
                            color: BasairColors.primaryGreen,
                            fontWeight: FontWeight.bold)),
                    const Spacer(),
                    IconButton(
                        tooltip: 'استماع الآية',
                        onPressed: onPlay,
                        icon: const Icon(Icons.play_circle_outline_rounded,
                            color: BasairColors.primaryGreen)),
                    IconButton(
                        tooltip: 'حفظ الآية',
                        onPressed: onBookmark,
                        icon: Icon(
                            isBookmarked
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: BasairColors.gold))
                  ]),
                  Text(ayah.text,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                          fontSize: fontSize,
                          height: 2,
                          color: const Color(0xFF2C302D),
                          fontFamily: 'Arial')),
                  const SizedBox(height: 8),
                  Row(children: [
                    Text('صفحة ${ayah.page} · جزء ${ayah.juz}',
                        style: const TextStyle(
                            fontSize: 10, color: BasairColors.secondaryText)),
                    const Spacer(),
                    TextButton(
                        onPressed: onRemember,
                        child: const Text('تعيين موضع القراءة')),
                    TextButton(
                        onPressed: onTafsir, child: const Text('التفسير'))
                  ]),
                ])),
      );
}

class QuranSearchPage extends StatefulWidget {
  const QuranSearchPage({super.key});
  @override
  State<QuranSearchPage> createState() => _QuranSearchPageState();
}

class _QuranSearchPageState extends State<QuranSearchPage> {
  final repository = QuranRepository.instance;
  final controller = TextEditingController();
  List<QuranAyah> results = const [];
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
          backgroundColor: BasairColors.cream,
          appBar: AppBar(
              backgroundColor: BasairColors.cream,
              foregroundColor: BasairColors.mainText,
              elevation: 0,
              title: const Text('البحث في القرآن')),
          body: ListView(padding: const EdgeInsets.all(16), children: [
            TextField(
                controller: controller,
                textDirection: TextDirection.rtl,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => setState(
                    () => results = repository.search(controller.text)),
                decoration: InputDecoration(
                    hintText: 'اكتب كلمة أو عبارة من القرآن...',
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: IconButton(
                        icon: const Icon(Icons.arrow_back_rounded),
                        onPressed: () => setState(() =>
                            results = repository.search(controller.text))),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide:
                            const BorderSide(color: BasairColors.divider)))),
            const SizedBox(height: 16),
            if (controller.text.isNotEmpty)
              Text('النتائج: ${results.length}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...results.map((ayah) => Card(
                elevation: 0,
                color: Colors.white,
                child: ListTile(
                    title: Text(ayah.text,
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontSize: 18, height: 1.8)),
                    subtitle: Text(
                        'سورة ${repository.surah(ayah.surah).name} · الآية ${ayah.ayah} · صفحة ${ayah.page}'),
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => QuranReaderPage(
                                surahNumber: ayah.surah,
                                initialAyah: ayah.ayah))))))
          ])));
}
