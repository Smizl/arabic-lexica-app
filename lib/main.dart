import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'models/word.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => WordProvider()..loadWords(), // загружаем слова сразу
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Arabic Lexica',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF1C1B18),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD6B36A),
          brightness: Brightness.dark,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
          bodyLarge: TextStyle(color: Colors.white),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
