import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class Word {
  final String arabic;
  final String transcription;
  final String translation;
  bool isFavorite;

  Word({
    required this.arabic,
    required this.transcription,
    required this.translation,
    this.isFavorite = false,
  });

  factory Word.fromJson(Map<String, dynamic> json) => Word(
    arabic: json['arabic'],
    transcription: json['transcription'],
    translation: json['translation'],
    isFavorite: json['isFavorite'] ?? false,
  );

  Map<String, dynamic> toJson() => {
    'arabic': arabic,
    'transcription': transcription,
    'translation': translation,
    'isFavorite': isFavorite,
  };
}

class CategoryWords {
  final String title;
  final List<Word> words;

  CategoryWords({required this.title, required this.words});

  factory CategoryWords.fromJson(Map<String, dynamic> json) => CategoryWords(
    title: json['title'],
    words: (json['words'] as List).map((w) => Word.fromJson(w)).toList(),
  );
}

// ================== ПРОВАЙДЕР ==================
class WordProvider with ChangeNotifier {
  List<CategoryWords> categories = [];

  Future<void> loadWords() async {
    final data = await rootBundle.loadString('assets/words.json');
    final jsonResult = json.decode(data) as List<dynamic>;
    categories = jsonResult.map((c) => CategoryWords.fromJson(c)).toList();
    notifyListeners();
  }

  void toggleFavorite(Word word) {
    word.isFavorite = !word.isFavorite;
    notifyListeners();
  }

  List<Word> get favorites {
    List<Word> fav = [];
    for (var c in categories) {
      fav.addAll(c.words.where((w) => w.isFavorite));
    }
    return fav;
  }
}
