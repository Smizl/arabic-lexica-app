import 'dart:async';
import '../models/word.dart'; // WordProvider и модели

/// ApiService имитирует сетевой REST API.
/// Данные фактически берутся из WordProvider (из JSON),
/// но возвращаются асинхронно с небольшой задержкой,
/// чтобы выглядеть как настоящий GET-запрос.
class ApiService {
  final WordProvider wordProvider;
  ApiService({required this.wordProvider});

  /// Получение всех категорий (имитация GET /categories)
  Future<List<CategoryWords>> getCategories() async {
    try {
      await Future.delayed(const Duration(seconds: 1)); // имитация сети
      return wordProvider.categories;
    } catch (e) {
      print('Ошибка при получении категорий: $e');
      return [];
    }
  }

  /// Получение всех слов одной категории (имитация GET /categories/{id}/words)
  Future<List<Word>> getWords(String categoryTitle) async {
    try {
      await Future.delayed(const Duration(seconds: 1)); // имитация сети
      final category = wordProvider.categories.firstWhere(
        (c) => c.title == categoryTitle,
        orElse: () => CategoryWords(title: '', words: []),
      );
      return category.words;
    } catch (e) {
      print('Ошибка при получении слов: $e');
      return [];
    }
  }
}
