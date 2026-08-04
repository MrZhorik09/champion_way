import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/language_screen.dart';

void main() {
  runApp(const ChampionWayApp());
}

class ChampionWayApp extends StatelessWidget {
  const ChampionWayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Путь чемпиона',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const LanguageScreen(),
    );
  }
}
