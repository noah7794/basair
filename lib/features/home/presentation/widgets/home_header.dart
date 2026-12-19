import 'package:flutter/material.dart';
import '../../../profile/presentation/pages/profile_page.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  static const Color primaryColor = Color(0xFF155E63);
  static const Color backgroundColor = Color(0xFFFAF8F2);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // خلفية السماء والسحب
          Positioned.fill(
            child: Image.asset(
              'assets/images/home_header_background.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),

          // تدرج ناعم أسفل الخلفية
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    backgroundColor.withOpacity(0.08),
                    backgroundColor.withOpacity(0.95),
                  ],
                  stops: const [0.45, 0.72, 1.0],
                ),
              ),
            ),
          ),

          // محتويات الرأس وشريط البحث
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 5, 18, 0),
              child: Column(
                children: [
                  // التحية والصورة الشخصية
                  Row(
                    children: [
                      // الصورة الشخصية
                      // الصورة الشخصية: الضغط عليها يفتح صفحة حسابي.
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ProfilePage(),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(50),
                        child: Container(
                          width: 50,
                          height: 50,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.9),
                            border: Border.all(
                              color: Colors.white,
                              width: 1.5,
                            ),
                          ),
                          child: const CircleAvatar(
                            backgroundColor: Color(0xFFE3E9E8),
                            child: Icon(
                              Icons.person_rounded,
                              size: 36,
                              color: HomeHeader.primaryColor,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // النص الترحيبي
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'مرحبًا بك',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Color.fromARGB(66, 18, 0, 0),
                                    blurRadius: 15,
                                    offset: Offset(3.0, 3.0),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'في رحلتك نحو بصيرة أوسع',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black38,
                                    blurRadius: 6,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 25),

                      // شعار بصائر
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Image.asset(
                              'assets/images/basair_logo.png',
                              width: 69,
                              height: 69,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(height: 3),
                            Text(
                              'بصائر',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(247, 241, 218, 174),
                                shadows: [
                                  Shadow(
                                    color: Colors.black38,
                                    blurRadius: 6,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 23),

                  // شريط البحث
                  Container(
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.97),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromARGB(255, 59, 95, 240)
                              .withOpacity(0.12),
                          blurRadius: 18,
                          spreadRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: TextField(
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right,
                      decoration: InputDecoration(
                        hintText: 'ابحث عن عالم، كتاب، آية، حديث...',
                        hintStyle: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF7C8B90),
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: primaryColor,
                          size: 24,
                        ),
                        suffixIcon: const Icon(
                          Icons.manage_search_rounded,
                          color: Color(0xFF91A0A3),
                          size: 20,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 17,
                          horizontal: 12,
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



// الشعار في اليسار والتحية في اليمين
