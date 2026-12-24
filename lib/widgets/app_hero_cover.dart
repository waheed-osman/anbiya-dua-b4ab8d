import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class AppHeroCover extends StatelessWidget {
  const AppHeroCover({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 380,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF1B4D3E), // تدرج الأخضر الغامق للإسلامي
            const Color(0xFF0F2E24),
          ],
        ),
        border: Border.all(
          color: const Color(0xFFD4AF37), // إطار ذهبي لامع
          width: 4,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // خلفية سماء غائمة وأشعة شمس
          Positioned.fill(
            child: Opacity(
              opacity: 0.35,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF2196F3),
                      Color(0xFF81D4FA),
                      Color(0xFF0F2E24),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // محتوى الشاشة الفني (قبة ومئذنة ومصحف وشخص يدعو)
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // شعار قبة ومئذنة ومصحف مفتوح بتصميم ذهبي
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.mosque_rounded, size: 54, color: Color(0xFFD4AF37)),
                  const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFD4AF37), width: 2),
                    ),
                    child: const Icon(Icons.menu_book_rounded, size: 36, color: Color(0xFFD4AF37)),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // العنوان المخصص: كلمة "دعاء" باللون الأبيض، وكلمة "الأنبياء" باللون الذهبي البارز
              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'دعاء ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        fontFamily: 'serif',
                        shadows: [
                          Shadow(
                            color: Colors.black45,
                            offset: Offset(2, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: 'الأنبياء',
                      style: TextStyle(
                        color: Color(0xFFD4AF37),
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        fontFamily: 'serif',
                        shadows: [
                          Shadow(
                            color: Colors.black54,
                            offset: Offset(2, 2),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // رمز الشخص الذي يرفع يديه للدعاء مع وميض روحاني
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.nordic_walking_rounded, size: 0, color: Colors.transparent),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Color(0xFFD4AF37).withValues(alpha: 0.5)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.self_improvement_rounded, color: Colors.white, size: 28),
                        SizedBox(width: 8),
                        Text(
                          'خشوع وتضرع لله تعالى',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
