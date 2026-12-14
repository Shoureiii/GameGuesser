import 'dart:math';

import 'game.dart';
import 'level_config.dart';

class QuizQuestion {
  final Game answer;
  final List<Game> choices;
  final String? imageUrl;

  const QuizQuestion({
    required this.answer,
    required this.choices,
    this.imageUrl,
  });

  /// Mode Random: 5 game acak, pengecoh acak.
  static List<QuizQuestion> createFromGames(List<Game> games) {
    if (games.length < 20) {
      throw Exception('Data game dari API tidak cukup untuk membuat kuis.');
    }

    final random = Random();
    final shuffledGames = List<Game>.from(games)..shuffle(random);
    final answers = shuffledGames.take(5).toList();
    final questions = <QuizQuestion>[];

    for (final answer in answers) {
      final distractors =
          shuffledGames.where((game) => game.id != answer.id).toList()
            ..shuffle(random);

      final choices = <Game>[answer, ...distractors.take(3)]..shuffle(random);

      questions.add(QuizQuestion(answer: answer, choices: choices));
    }

    return questions;
  }

  /// Mode Level: jawaban ditentukan oleh [config], pengecoh dipilih dengan
  /// seed tetap sehingga soal selalu sama untuk setiap level.
  static List<QuizQuestion> createForLevel(
    List<Game> games,
    LevelConfig config,
  ) {
    if (games.length < 20) {
      throw Exception('Data game dari API tidak cukup untuk membuat kuis.');
    }

    // Diurutkan berdasarkan id agar hasil tidak bergantung pada urutan API.
    final sortedGames = List<Game>.from(games)
      ..sort((a, b) => a.id.compareTo(b.id));
    final random = Random(config.level * 97 + 13);
    final questions = <QuizQuestion>[];

    for (final title in config.answerTitles) {
      final answer = _findByTitle(sortedGames, title);

      if (answer == null) {
        throw Exception('Game "$title" tidak ditemukan pada data API.');
      }

      var pool = sortedGames.where((game) => game.id != answer.id).toList();

      if (config.sameGenre) {
        pool = _narrow(pool, (game) => game.genre == answer.genre);
      }
      if (config.samePlatform) {
        pool = _narrow(pool, (game) => game.platform == answer.platform);
      }

      pool.shuffle(random);

      final choices = <Game>[answer, ...pool.take(3)]..shuffle(random);

      questions.add(QuizQuestion(answer: answer, choices: choices));
    }

    return questions;
  }

  static Game? _findByTitle(List<Game> games, String title) {
    final target = title.trim().toLowerCase();

    for (final game in games) {
      if (game.title.trim().toLowerCase() == target) {
        return game;
      }
    }

    return null;
  }

  /// Mempersempit kandidat pengecoh. Jika hasilnya kurang dari 3 game,
  /// kandidat semula dipakai agar soal tetap bisa dibuat.
  static List<Game> _narrow(List<Game> pool, bool Function(Game) test) {
    final narrowed = pool.where(test).toList();
    return narrowed.length >= 3 ? narrowed : pool;
  }
}
