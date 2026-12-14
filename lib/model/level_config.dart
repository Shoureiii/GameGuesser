/// Konfigurasi satu level pada Mode Level.
///
/// Tingkat kesulitan diatur dengan tiga cara:
/// 1. Daftar game jawaban dipilih manual dari yang populer ke yang jarang dikenal.
/// 2. Petunjuk (genre dan platform) dikurangi di level yang lebih tinggi.
/// 3. Pilihan pengecoh dibuat makin mirip (genre dan platform yang sama).
class LevelConfig {
  final int level;
  final String name;
  final String description;
  final List<String> answerTitles;
  final bool showGenre;
  final bool showPlatform;
  final bool sameGenre;
  final bool samePlatform;

  const LevelConfig({
    required this.level,
    required this.name,
    required this.description,
    required this.answerTitles,
    required this.showGenre,
    required this.showPlatform,
    required this.sameGenre,
    required this.samePlatform,
  });

  /// Jumlah jawaban benar minimal untuk membuka level berikutnya.
  static const int passScore = 4;

  static const List<LevelConfig> levels = [
    LevelConfig(
      level: 1,
      name: 'Pemula',
      description: 'Game yang dikenal hampir semua orang',
      answerTitles: [
        'Fortnite',
        'Genshin Impact',
        'Valorant',
        'League of Legends',
        'Roblox',
      ],
      showGenre: true,
      showPlatform: true,
      sameGenre: false,
      samePlatform: false,
    ),
    LevelConfig(
      level: 2,
      name: 'Pemain',
      description: 'Game populer di kalangan gamer',
      answerTitles: [
        'Apex Legends',
        'Overwatch',
        'Rocket League',
        'Dota 2',
        'Hearthstone: Heroes of Warcraft',
      ],
      showGenre: true,
      showPlatform: true,
      sameGenre: false,
      samePlatform: false,
    ),
    LevelConfig(
      level: 3,
      name: 'Gamer',
      description: 'Petunjuk platform dihilangkan, pengecoh segenre',
      answerTitles: [
        'Team Fortress 2',
        'Warframe',
        'Lost Ark',
        'Destiny 2',
        'Path of Exile',
      ],
      showGenre: true,
      showPlatform: false,
      sameGenre: true,
      samePlatform: false,
    ),
    LevelConfig(
      level: 4,
      name: 'Veteran',
      description: 'Game niche, hanya gambar sebagai petunjuk',
      answerTitles: [
        'MapleStory',
        'Albion Online',
        'Wizard101',
        'Star Trek Online',
        'Neverwinter',
      ],
      showGenre: false,
      showPlatform: false,
      sameGenre: true,
      samePlatform: false,
    ),
    LevelConfig(
      level: 5,
      name: 'Legenda',
      description: 'Game lama yang jarang dikenal, pengecoh sangat mirip',
      answerTitles: [
        'Florensia',
        'Ryzom',
        'Priston Tale',
        'Twelve Sky 2',
        'Seal Online',
      ],
      showGenre: false,
      showPlatform: false,
      sameGenre: true,
      samePlatform: true,
    ),
  ];
}
