import 'package:flutter/material.dart';

import '../model/level_config.dart';
import '../route_observer.dart';
import '../service/progress_service.dart';
import '../widget/error_view.dart';
import 'quiz_page.dart';

class LevelSelectPage extends StatefulWidget {
  const LevelSelectPage({super.key});

  @override
  State<LevelSelectPage> createState() => _LevelSelectPageState();
}

class _LevelSelectPageState extends State<LevelSelectPage> with RouteAware {
  late Future<LevelProgress> _progressFuture;

  @override
  void initState() {
    super.initState();
    _progressFuture = ProgressService.load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final route = ModalRoute.of(context);
    if (route != null) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  /// Dipanggil saat pengguna kembali ke halaman ini dari halaman di atasnya.
  @override
  void didPopNext() {
    _reload();
  }

  void _reload() {
    setState(() {
      _progressFuture = ProgressService.load();
    });
  }

  void _openLevel(LevelConfig level) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => QuizPage(level: level)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MODE LEVEL',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<LevelProgress>(
        future: _progressFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError &&
              snapshot.connectionState == ConnectionState.done) {
            return ErrorView(
              message: snapshot.error.toString(),
              onRetry: _reload,
            );
          }

          final progress = snapshot.data;

          if (progress == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  'Benar minimal ${LevelConfig.passScore} dari 5 soal '
                  'untuk membuka level berikutnya.',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 16),
                for (final level in LevelConfig.levels)
                  _LevelCard(
                    level: level,
                    unlocked: level.level <= progress.unlockedLevel,
                    bestScore: progress.bestScores[level.level],
                    onTap: () => _openLevel(level),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  final LevelConfig level;
  final bool unlocked;
  final int? bestScore;
  final VoidCallback onTap;

  const _LevelCard({
    required this.level,
    required this.unlocked,
    required this.bestScore,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final passed = bestScore != null && bestScore! >= LevelConfig.passScore;

    final String status;
    if (!unlocked) {
      status = 'Terkunci. Selesaikan level ${level.level - 1} dengan skor '
          'minimal ${LevelConfig.passScore}/5.';
    } else if (bestScore == null) {
      status = 'Belum dimainkan';
    } else {
      status = 'Skor terbaik: $bestScore/5';
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Opacity(
        opacity: unlocked ? 1 : 0.5,
        child: Card(
          color: const Color(0xFF242430),
          clipBehavior: Clip.antiAlias,
          margin: EdgeInsets.zero,
          child: InkWell(
            onTap: unlocked ? onTap : null,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFF7456F1),
                    child: Text(
                      '${level.level}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          level.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          level.description,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          status,
                          style: TextStyle(
                            fontSize: 13,
                            color: passed
                                ? Colors.greenAccent
                                : const Color(0xFFB9A9FF),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    !unlocked
                        ? Icons.lock
                        : passed
                            ? Icons.check_circle
                            : Icons.play_arrow,
                    color: passed ? Colors.greenAccent : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
