import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

class RecipeFinderApp extends StatelessWidget {
  const RecipeFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFF1fbfb8),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      cardTheme: const CardTheme(
        elevation: 1,
        margin: EdgeInsets.zero,
      ),
    );
    return MaterialApp(
      title: 'Recipe Finder',
      debugShowCheckedModeBanner: false,
      theme: theme,
      darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1fbfb8), brightness: Brightness.dark),
      ),
      home: const HomeScreen(),
    );
  }
}
