import 'package:flutter/material.dart';
import 'dart:math';
import '../models/sentence.dart';
import 'package:flutter/foundation.dart';

class SentencesPage extends StatefulWidget {
  const SentencesPage({super.key});

  @override
  State<SentencesPage> createState() => _SentencesPageState();
}

class _SentencesPageState extends State<SentencesPage> {
  final List<Sentence> sentences = [
    Sentence(
      arabic: "أنا أحب اللغة العربية",
      transcription: "Ana uḥibbu al-lughata al-ʿarabiyya",
      translation: "Я люблю арабский язык",
      words: ["أنا", "أحب", "اللغة", "العربية"],
    ),
    Sentence(
      arabic: "هذا بيت كبير",
      transcription: "Hādhā baytun kabīr",
      translation: "Это большой дом",
      words: ["هذا", "بيت", "كبير"],
    ),
  ];

  late Sentence current;
  List<String> pool = [];
  List<String> answer = [];
  bool showOriginal = true;

  @override
  void initState() {
    super.initState();
    loadNext();
  }

  void loadNext() {
    current = sentences[Random().nextInt(sentences.length)];
    pool = List.from(current.words)..shuffle();
    answer = [];
    showOriginal = true;
    setState(() {});
  }

  void check() {
    final correct = listEquals(answer, current.words);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: const Color(0xFF2A2925),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                correct ? Icons.check_circle : Icons.error,
                size: 64,
                color: correct ? const Color(0xFFD6B36A) : Colors.redAccent,
              ),
              const SizedBox(height: 16),
              Text(
                correct ? "Правильно" : "Неверно",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: correct ? const Color(0xFFD6B36A) : Colors.redAccent,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                correct
                    ? "Ты правильно собрала предложение 🌙"
                    : "В арабском языке порядок слов\nочень важен",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 15),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD6B36A),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    loadNext(); // ⬅️ ВСЕГДА идём дальше
                  },
                  child: const Text("Следующее"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1C18),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// 🌙 ЗАГОЛОВОК
              Text(
                showOriginal ? "Запомни предложение" : "Собери предложение",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFD6B36A),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              /// RTL ПРЕДУПРЕЖДЕНИЕ
              const Text(
                "Арабский язык читается справа налево",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60, fontSize: 14),
              ),

              const SizedBox(height: 36),

              if (showOriginal) ...[
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text(
                          current.arabic,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        current.transcription,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        current.translation,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 44),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD6B36A),
                          foregroundColor: Colors.black,
                          minimumSize: const Size(220, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () => setState(() => showOriginal = false),
                        child: const Text("Начать"),
                      ),
                    ],
                  ),
                ),
              ]
              /// 🧩 DRAG & DROP
              else ...[
                DragTarget<String>(
                  onAccept: (word) {
                    setState(() {
                      pool.remove(word);
                      answer.add(word);
                    });
                  },
                  builder: (_, __, ___) => Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2925),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFD6B36A)),
                    ),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: answer.isEmpty
                            ? const [
                                Text(
                                  "Перетащи слова сюда",
                                  style: TextStyle(color: Colors.white54),
                                ),
                              ]
                            : answer.map(buildWord).toList(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: pool.map((w) {
                      return Draggable<String>(
                        data: w,
                        feedback: buildWord(w, dragging: true),
                        childWhenDragging: buildWord(w, faded: true),
                        child: buildWord(w),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: answer.length == current.words.length
                      ? check
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD6B36A),
                    foregroundColor: Colors.black,
                    minimumSize: const Size(220, 50),
                  ),
                  child: const Text("Проверить"),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget buildWord(String word, {bool dragging = false, bool faded = false}) {
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: faded ? Colors.black26 : const Color(0xFFD6B36A),
          borderRadius: BorderRadius.circular(16),
          boxShadow: dragging
              ? []
              : const [
                  BoxShadow(
                    color: Colors.black45,
                    blurRadius: 6,
                    offset: Offset(2, 4),
                  ),
                ],
        ),
        child: Text(
          word,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
