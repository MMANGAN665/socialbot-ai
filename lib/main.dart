import 'package:flutter/material.dart';
import 'screens/landing_page.dart';

void main() {
  runApp(const SocialBotApp());
}

class SocialBotApp extends StatelessWidget {
  const SocialBotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SocialBot AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFE4F222),
          secondary: const Color(0xFF6C47FF),
          surface: const Color(0xFF0A1428),
          background: const Color(0xFF0A1428),
          onPrimary: const Color(0xFF1A1A2E),
          onSecondary: Colors.white,
          onSurface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFF0A1428),
      ),
      home: const LandingPage(),
    );
  }
}
