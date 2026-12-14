import 'package:shared_preferences/shared_preferences.dart';

import '../model/level_config.dart';

class LevelProgress {
  final int unlockedLevel;
  final Map<int, int?> bestScores;

  const LevelProgress({
    required this.unlockedLevel,
    required this.bestScores,
  });
}

/// Menyimpan progres Mode Level di penyimpanan lokal perangkat.
class ProgressService {
  static const String _unlockedKey = 'unlocked_level';

  static String _bestScoreKey(int level) => 'best_score_level_$level';

  static Future<LevelProgress> load() async {
    final prefs = await SharedPreferences.getInstance();
    final unlocked = prefs.getInt(_unlockedKey) ?? 1;

    final bestScores = <int, int?>{};
    for (final level in LevelConfig.levels) {
      bestScores[level.level] = prefs.getInt(_bestScoreKey(level.level));
    }

    return LevelProgress(unlockedLevel: unlocked, bestScores: bestScores);
  }

  /// Menyimpan skor terbaik dan membuka level berikutnya jika skor lulus.
  static Future<void> saveResult({
    required int level,
    required int score,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final best = prefs.getInt(_bestScoreKey(level)) ?? -1;
    if (score > best) {
      await prefs.setInt(_bestScoreKey(level), score);
    }

    final unlocked = prefs.getInt(_unlockedKey) ?? 1;
    final isLastLevel = level >= LevelConfig.levels.length;

    if (score >= LevelConfig.passScore && !isLastLevel && level + 1 > unlocked) {
      await prefs.setInt(_unlockedKey, level + 1);
    }
  }
}
