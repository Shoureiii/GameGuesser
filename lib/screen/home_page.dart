import 'package:flutter/material.dart';

import 'level_select_page.dart';
import 'quiz_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openLevelMode(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const LevelSelectPage()),
    );
  }

  void _openRandomMode(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const QuizPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.videogame_asset,
                  size: 72,
                  color: Color(0xFFB9A9FF),
                ),
                const SizedBox(height: 12),
                const Text(
                  'TEBAK GAME',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Bisakah kamu menebak game dari gambarnya?',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 32),
                _ModeCard(
                  icon: Icons.layers,
                  title: 'Mode Level',
                  description:
                      'Lima level dari game populer sampai yang jarang dikenal. '
                      'Benar minimal 4 dari 5 soal untuk membuka level berikutnya.',
                  onTap: () => _openLevelMode(context),
                ),
                const SizedBox(height: 14),
                _ModeCard(
                  icon: Icons.shuffle,
                  title: 'Mode Random',
                  description:
                      'Lima game acak dengan jawaban benar atau salah '
                      'langsung ditampilkan setelah menjawab.',
                  onTap: () => _openRandomMode(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _ModeCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF242430),
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Icon(icon, size: 36, color: const Color(0xFFB9A9FF)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
