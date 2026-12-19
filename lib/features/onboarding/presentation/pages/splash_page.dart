import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // صورة الخلفية
          Image.asset(
            'assets/images/splash_background.png',
            fit: BoxFit.fill,
          ),

          // طبقة خفيفة لتحسين وضوح النصوص
          Container(
            color: Colors.black.withOpacity(0.12),
          ),

          // محتويات شاشة البداية
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 28,
              ),
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  // اسم التطبيق
                  const Text(
                    'بصائر',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // الاسم باللغة الإنجليزية
                  const Text(
                    'BASAIR',
                    style: TextStyle(
                      fontSize: 18,
                      letterSpacing: 5,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // العبارة التعريفية
                  const Text(
                    'رحلة معرفة .. حياة أعمق',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),

                  const Spacer(flex: 3),

                  // زر البداية
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        debugPrint('تم الضغط على زر ابدأ');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 32, 107, 98),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'ابدأ',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
