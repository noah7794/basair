import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuranSurah {
  const QuranSurah({
    required this.number,
    required this.name,
    required this.ayahCount,
    required this.revelation,
    required this.firstPosition,
    required this.lastPosition,
  });

  final int number;
  final String name;
  final int ayahCount;
  final String revelation;
  final int firstPosition;
  final int lastPosition;

  factory QuranSurah.fromJson(Map<String, dynamic> json) => QuranSurah(
        number: json['number'] as int,
        name: json['name'] as String,
        ayahCount: json['ayahCount'] as int,
        revelation: json['revelation'] as String,
        firstPosition: json['firstPosition'] as int,
        lastPosition: json['lastPosition'] as int,
      );
}

class QuranAyah {
  const QuranAyah({
    required this.id,
    required this.surah,
    required this.ayah,
    required this.text,
    required this.plainText,
    required this.page,
    required this.juz,
    required this.wordCount,
  });

  final String id;
  final int surah;
  final int ayah;
  final String text;
  final String plainText;
  final int page;
  final int juz;
  final int wordCount;

  factory QuranAyah.fromJson(Map<String, dynamic> json) => QuranAyah(
        id: json['id'] as String,
        surah: json['surah'] as int,
        ayah: json['ayah'] as int,
        text: json['text'] as String,
        plainText: (json['plainText'] as String?) ?? json['text'] as String,
        page: json['page'] as int,
        juz: json['juz'] as int,
        wordCount: json['wordCount'] as int,
      );
}

class QuranTafsir {
  const QuranTafsir({required this.surah, required this.ayah, required this.text});

  final int surah;
  final int ayah;
  final String text;
}

class QuranReciter {
  const QuranReciter({required this.name, required this.folder, required this.bitrate});

  final String name;
  final String folder;
  final String bitrate;
}

class QuranRepository {
  QuranRepository._();
  static final QuranRepository instance = QuranRepository._();

  List<QuranSurah> surahs = const [];
  List<QuranAyah> ayahs = const [];
  Map<String, QuranTafsir> tafsir = const {};
  List<QuranReciter> reciters = const [];
  Set<String> bookmarks = <String>{};
  String? lastReading;

  Future<void>? _loading;

  Future<void> load() {
    return _loading ??= _loadData();
  }

  Future<void> _loadData() async {
    final quranJson = jsonDecode(await rootBundle.loadString('assets/data/quran-hafs.json')) as Map<String, dynamic>;
    surahs = (quranJson['surahs'] as List<dynamic>)
        .map((item) => QuranSurah.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
    ayahs = (quranJson['verses'] as List<dynamic>)
        .map((item) => QuranAyah.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);

    final tafsirJson = jsonDecode(await rootBundle.loadString('assets/data/tafsir-arabic-moyassar.json')) as Map<String, dynamic>;
    tafsir = {
      for (final item in tafsirJson['entries'] as List<dynamic>)
        '${item['surah']}:${item['ayah']}': QuranTafsir(
          surah: item['surah'] as int,
          ayah: item['ayah'] as int,
          text: item['translation'] as String,
        ),
    };

    final audioJson = jsonDecode(await rootBundle.loadString('assets/data/audio-catalog.json')) as Map<String, dynamic>;
    reciters = (audioJson['reciters'] as List<dynamic>)
        .where((item) => item['active'] == true)
        .map((item) => QuranReciter(
              name: item['nameAr'] as String,
              folder: item['folder'] as String,
              bitrate: item['bitrate'] as String,
            ))
        .toList(growable: false);

    final preferences = await SharedPreferences.getInstance();
    bookmarks = (preferences.getStringList('basair-quran-bookmarks') ?? <String>[]).toSet();
    lastReading = preferences.getString('basair-quran-last-reading');
  }

  QuranSurah surah(int number) => surahs.firstWhere((item) => item.number == number);

  List<QuranAyah> ayahsOf(int number) => ayahs.where((item) => item.surah == number).toList(growable: false);

  List<QuranAyah> search(String query) {
    final normalized = query.trim().replaceAll(RegExp(r'[ًٌٍَُِْـۡ]'), '');
    if (normalized.isEmpty) return const [];
    return ayahs.where((item) {
      final text = item.plainText.replaceAll(RegExp(r'[ًٌٍَُِْـۡ]'), '');
      return text.contains(normalized);
    }).take(80).toList(growable: false);
  }

  QuranTafsir? tafsirFor(QuranAyah ayah) => tafsir[ayah.id];

  Future<void> toggleBookmark(QuranAyah ayah) async {
    if (bookmarks.contains(ayah.id)) {
      bookmarks.remove(ayah.id);
    } else {
      bookmarks.add(ayah.id);
    }
    final preferences = await SharedPreferences.getInstance();
    await preferences.setStringList('basair-quran-bookmarks', bookmarks.toList());
  }

  Future<void> remember(QuranAyah ayah) async {
    lastReading = ayah.id;
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString('basair-quran-last-reading', ayah.id);
  }

  String audioUrl(QuranReciter reciter, QuranAyah ayah) {
    final surah = ayah.surah.toString().padLeft(3, '0');
    final verse = ayah.ayah.toString().padLeft(3, '0');
    return 'https://everyayah.com/data/${reciter.folder}/$surah$verse.mp3';
  }
}
