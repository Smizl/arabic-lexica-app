class Sentence {
  final String arabic;
  final String transcription;
  final String translation;
  final List<String> words; // разбитое предложение

  Sentence({
    required this.arabic,
    required this.transcription,
    required this.translation,
    required this.words,
  });
}
