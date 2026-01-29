import '../models/word.dart';

/// Подсчёт правильных ответов в тесте
int calculateCorrectAnswers(List<Word> words, Map<int, String> answers) {
  int correct = 0;
  for (int i = 0; i < words.length; i++) {
    if (answers[i] == words[i].translation) correct++;
  }
  return correct;
}
