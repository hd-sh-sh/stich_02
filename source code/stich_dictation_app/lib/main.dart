import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/dictation_screen.dart';
import 'screens/home_screen.dart';
import 'screens/result_screen.dart';

void main() {
  runApp(const DictationApp());
}

class DictationApp extends StatelessWidget {
  const DictationApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF39C9F1),
        primary: const Color(0xFF39C9F1),
        secondary: const Color(0xFFFFC857),
        surface: const Color(0xFFF7FBFF),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stitch Dictation',
      theme: baseTheme.copyWith(
        scaffoldBackgroundColor: const Color(0xFFF7FBFF),
        textTheme: GoogleFonts.notoSansKrTextTheme(baseTheme.textTheme).copyWith(
          titleLarge: GoogleFonts.notoSansKr(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF273043),
          ),
          titleMedium: GoogleFonts.notoSansKr(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF273043),
          ),
          bodyMedium: GoogleFonts.notoSansKr(
            fontSize: 14,
            color: const Color(0xFF4C5B6B),
          ),
        ),
      ),
      routes: {
        '/': (context) => const HomeScreen(),
        DictationScreen.routeName: (context) => const DictationScreen(),
        ResultScreen.routeName: (context) => const ResultScreen(),
      },
      initialRoute: '/',
    );
  }
}
