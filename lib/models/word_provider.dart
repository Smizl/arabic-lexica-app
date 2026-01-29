import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'word.dart'; // импорт твоего Word и CategoryWords

class WordProvider with ChangeNotifier {
  List<CategoryWords> categories = [];

  // Загрузка слов из JSON
  Future<void> loadWords() async {
    final data = await rootBundle.loadString('assets/words.json');
    final jsonResult = json.decode(data) as List<dynamic>;
    categories = jsonResult.map((c) => CategoryWords.fromJson(c)).toList();
    notifyListeners();
  }

  // Переключение избранного
  void toggleFavorite(Word word) {
    word.isFavorite = !word.isFavorite;
    notifyListeners();
  }

  // Список всех избранных слов
  List<Word> get favorites {
    List<Word> fav = [];
    for (var c in categories) {
      fav.addAll(c.words.where((w) => w.isFavorite));
    }
    return fav;
  }
}
