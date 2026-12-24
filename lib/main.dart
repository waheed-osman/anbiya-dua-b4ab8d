import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_theme.dart';
import 'providers/app_provider.dart';
import 'screens/main_container_screen.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: const AnbiyaDuaApp(),
    ),
  );
}

class AnbiyaDuaApp extends StatelessWidget {
  const AnbiyaDuaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'أدعية الأنبياء',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Builder(
            builder: (context) {
              return Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: const Color(0xFF072B5C),
                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                    child: const Text(
                      'بسم الله الرحمن الرحيم',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'serif',
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                  Expanded(child: child ?? const SizedBox.shrink()),
                ],
              );
            },
          ),
        );
      },
      home: const MainContainerScreen(),
    );
  }
}

