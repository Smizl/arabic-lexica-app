import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/word.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WordProvider>();
    final favorites = provider.favorites;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: favorites.isEmpty
            ? _EmptyFavorites()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "⭐ Избранные слова",
                    style: TextStyle(
                      color: Color(0xFFD6B36A),
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.builder(
                      itemCount: favorites.length,
                      itemBuilder: (_, i) {
                        final word = favorites[i];
                        return _FavoriteCard(
                          word: word,
                          onRemove: () => provider.toggleFavorite(word),
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _FavoriteCard extends StatelessWidget {
  final Word word;
  final VoidCallback onRemove;

  const _FavoriteCard({required this.word, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF2A2925),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Текст
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      word.arabic,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    word.transcription,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    word.translation,
                    style: const TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ],
              ),
            ),

            // Кнопка
            IconButton(
              icon: const Icon(Icons.star, color: Color(0xFFD6B36A), size: 28),
              onPressed: onRemove,
              tooltip: "Убрать из избранного",
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyFavorites extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.star_border, size: 64, color: Colors.white38),
          SizedBox(height: 16),
          Text(
            "Здесь будут ваши\nизбранные слова",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
