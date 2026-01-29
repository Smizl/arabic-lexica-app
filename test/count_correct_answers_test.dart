import 'package:flutter_test/flutter_test.dart';
import 'package:arabic_lexica_app/models/word.dart';
import 'package:arabic_lexica_app/pages/tests_page.dart'; // countCorrectAnswers

void main() {
  group('countCorrectAnswers', () {
    test('подсчёт правильных ответов', () {
      final words = [
        Word(arabic: 'مرحبا', transcription: 'Marhaba', translation: 'Привет'),
        Word(arabic: 'بيت', transcription: 'Bayt', translation: 'Дом'),
      ];

      final Map<int, String> answers = {
        0: 'Привет',
        1: 'Кошка',
      }; // ⚠ указываем тип явно

      final result = countCorrectAnswers(words, answers);

      expect(result, 1);
    });

    test('пустые ответы', () {
      final words = [
        Word(arabic: 'مرحبا', transcription: 'Marhaba', translation: 'Привет'),
      ];

      final Map<int, String> answers = {}; // пустой Map

      final result = countCorrectAnswers(words, answers);

      expect(result, 0);
    });

    test('все ответы правильные', () {
      final words = [
        Word(arabic: 'مرحبا', transcription: 'Marhaba', translation: 'Привет'),
        Word(arabic: 'بيت', transcription: 'Bayt', translation: 'Дом'),
      ];

      final Map<int, String> answers = {0: 'Привет', 1: 'Дом'};

      final result = countCorrectAnswers(words, answers);

      expect(result, 2);
    });
  });
}
