import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/word.dart';
import '../pages/categories_page.dart';
import '../pages/favorites_page.dart';
import '../pages/sentences_page.dart';
import '../pages/tests_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    Provider.of<WordProvider>(context, listen: false).loadWords();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WordProvider>(context);
    final pages = [
      CategoriesPage(),
      FavoritesPage(),
      const SentencesPage(),
      TestsPage(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: const Color(0xFF2A2925),
        selectedItemColor: const Color(0xFFD6B36A),
        unselectedItemColor: Colors.white70,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Категории',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Избранное'),
          BottomNavigationBarItem(
            icon: Icon(Icons.text_snippet),
            label: 'Предложения',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Тесты'),
        ],
      ),
    );
  }
}
