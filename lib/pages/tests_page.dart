import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/word.dart';
import '../services/api_service.dart';

/// ==========================
/// Функция для подсчёта правильных ответов
/// ==========================
int countCorrectAnswers(List<Word> words, Map<int, String> answers) {
  int correct = 0;
  for (int i = 0; i < words.length; i++) {
    if (answers[i] == words[i].translation) correct++;
  }
  return correct;
}

/// ==========================
/// Страница тестов
/// ==========================
class TestsPage extends StatefulWidget {
  const TestsPage({super.key});

  @override
  State<TestsPage> createState() => _TestsPageState();
}

class _TestsPageState extends State<TestsPage> {
  String? selectedCategory;
  List<Word> currentWords = [];
  Map<int, String> answers = {};
  bool showResult = false;
  int correct = 0;

  late ApiService apiService;
  late Future<List<CategoryWords>> categoriesFuture;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<WordProvider>(context, listen: false);
    apiService = ApiService(wordProvider: provider);
    categoriesFuture = apiService.getCategories();
  }

  void selectCategory(String categoryTitle) async {
    setState(() {
      selectedCategory = categoryTitle;
      currentWords = [];
      answers = {};
      showResult = false;
      correct = 0;
    });

    final words = await apiService.getWords(categoryTitle);
    if (!mounted) return;
    setState(() {
      currentWords = words;
    });
  }

  void calculateResult() {
    correct = 0;
    for (int i = 0; i < currentWords.length; i++) {
      if (answers[i] == currentWords[i].translation) correct++;
    }
    setState(() => showResult = true);
  }

  void resetToCategories() {
    setState(() {
      selectedCategory = null;
      currentWords = [];
      answers = {};
      showResult = false;
      correct = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1C18),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FutureBuilder<List<CategoryWords>>(
            future: categoriesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError || !snapshot.hasData) {
                return const Center(
                  child: Text(
                    "Ошибка загрузки категорий",
                    style: TextStyle(color: Colors.white),
                  ),
                );
              }

              final categories = snapshot.data!;
              return Column(
                children: [
                  // Dropdown категорий
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2925),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButton<String>(
                        value: selectedCategory,
                        hint: const Text(
                          "Выберите категорию",
                          style: TextStyle(color: Colors.white70),
                        ),
                        dropdownColor: const Color(0xFF2A2925),
                        style: const TextStyle(color: Colors.white),
                        items: categories
                            .map(
                              (c) => DropdownMenuItem(
                                value: c.title,
                                child: Text(c.title),
                              ),
                            )
                            .toList(),
                        onChanged: (val) => selectCategory(val!),
                        underline: const SizedBox(),
                        iconEnabledColor: Colors.amber,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Инструкция
                  if (currentWords.isNotEmpty && !showResult)
                    const Text(
                      "Выберите правильный перевод слова",
                      style: TextStyle(color: Colors.white60, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  const SizedBox(height: 20),

                  // Слова / тест
                  if (currentWords.isEmpty)
                    Expanded(
                      child: Center(
                        child: Text(
                          selectedCategory == null
                              ? "Выберите категорию, чтобы пройти тест"
                              : "Загрузка слов...",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  else
                    Expanded(
                      child: ListView.builder(
                        itemCount: currentWords.length,
                        itemBuilder: (_, i) {
                          final word = currentWords[i];
                          final options = [
                            word.translation,
                            for (var w in currentWords.where((x) => x != word))
                              w.translation,
                          ]..shuffle();

                          return Card(
                            color: const Color(0xFF2A2925),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            elevation: 4,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Что значит "${word.arabic}"?',
                                    style: const TextStyle(
                                      color: Color(0xFFD6B36A),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: options.map((o) {
                                      final isSelected = answers[i] == o;
                                      return ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: isSelected
                                              ? Colors.amber
                                              : const Color(0xFFD6B36A),
                                          foregroundColor: Colors.black,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 12,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            answers[i] = o;
                                            showResult = false;
                                          });
                                        },
                                        child: Text(
                                          o,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                  // Кнопки результата
                  if (currentWords.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        children: [
                          if (!showResult)
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFD6B36A),
                                foregroundColor: Colors.black,
                                minimumSize: const Size(double.infinity, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: calculateResult,
                              child: const Text(
                                "Показать результат",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          if (showResult) ...[
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.85),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                "✅ Правильных ответов: $correct из ${currentWords.length}",
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFD6B36A),
                                foregroundColor: Colors.black,
                                minimumSize: const Size(double.infinity, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: resetToCategories,
                              child: const Text(
                                "Выбрать другую категорию",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
