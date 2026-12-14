import 'package:flutter/material.dart';

import '../model/level_config.dart';
import 'quiz_page.dart';

/// Hasil Mode Level: menentukan lulus atau tidaknya sebuah level.
class LevelResultPage extends StatelessWidget {
  final LevelConfig level;
  final int score;
  final int totalQuestions;

  const LevelResultPage({
    super.key,
    required this.level,
    required this.score,
    required this.totalQuestions,
  });

  bool get _passed => score >= LevelConfig.passScore;
  bool get _isLastLevel => level.level >= LevelConfig.levels.length;

  void _openLevel(BuildContext context, LevelConfig target) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => QuizPage(level: target)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String title;
    final String message;

    if (_passed && _isLastLevel) {
      title = 'Semua level selesai!';
      message = 'Kamu menaklukkan level tersulit.';
    } else if (_passed) {
      title = 'Level ${level.level} lulus!';
      message = 'Level ${level.level + 1} sudah terbuka.';
    } else {
      title = 'Belum lulus';
      message = 'Butuh minimal ${LevelConfig.passScore} dari '
          '$totalQuestions jawaban benar untuk membuka level berikutnya.';
    }

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                _passed ? Icons.emoji_events : Icons.replay_circle_filled,
                size: 84,
                color: _passed
                    ? const Color(0xFFFFD166)
                    : Colors.orangeAccent,
                semanticLabel: _passed ? 'Lulus' : 'Belum lulus',
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Level ${level.level} · ${level.name}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFFB9A9FF)),
              ),
              const SizedBox(height: 10),
              Text(
                'Skor: $score / $totalQuestions',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 24),
              if (_passed && !_isLastLevel)
                FilledButton.icon(
                  onPressed: () => _openLevel(
                    context,
                    LevelConfig.levels[level.level],
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: Text('Lanjut ke Level ${level.level + 1}'),
                ),
              if (!_passed)
                FilledButton.icon(
                  onPressed: () => _openLevel(context, level),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Coba lagi'),
                ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.layers),
                label: const Text('Pilih level'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
