import 'package:flutter/material.dart';
import '../features/onboarding/presentation/pages/splash_page.dart';
import '../features/home/presentation/pages/home_page.dart';

class BasairApp extends StatelessWidget {
  const BasairApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بصائر',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF12645F),
        ),
      ),
      home: const HomePage(),
    );
  }
}
