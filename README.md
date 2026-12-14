# GameGuesser

Aplikasi kuis mobile berbasis Flutter untuk menebak judul game free-to-play dari gambarnya. Data game diambil dari [FreeToGame API](https://www.freetogame.com/api-doc).

Proyek ini adalah pengembangan dari tugas UTS Mobile Programming dan dikerjakan sebagai tugas UAS.

## Fitur Utama

- Pengambilan data game dari FreeToGame API (judul, thumbnail, genre, platform, screenshot).
- Kuis pilihan ganda: gambar game sebagai petunjuk, empat pilihan judul, lima soal per sesi.
- Penanganan kondisi loading, berhasil, dan error (dengan tombol "Coba lagi") menggunakan `FutureBuilder`.

## Fitur dan Halaman Baru pada UAS

| Halaman | Fungsi |
|---|---|
| `HomePage` | Beranda untuk memilih Mode Level atau Mode Random. |
| `LevelSelectPage` | Daftar lima level. Level berikutnya terkunci sampai level sebelumnya dilewati. Menampilkan skor terbaik tiap level. |
| `QuizPage` (dimodifikasi) | Dipakai bersama oleh dua mode. Mode Level tanpa umpan balik per soal, Mode Random dengan umpan balik benar atau salah. |
| `LevelResultPage` | Hasil Mode Level. Lulus jika benar minimal 4 dari 5 soal, lalu membuka level berikutnya. Jika belum lulus, pengguna bisa mencoba lagi. |
| `ResultPage` | Hasil Mode Random (dari UTS), ditambah tombol kembali ke beranda. |

Alur navigasi:

```
HomePage ──► LevelSelectPage ──► QuizPage(level) ──► LevelResultPage
   │                  ▲                                    │
   │                  └────────────────────────────────────┘
   └────────────► QuizPage (random) ──► ResultPage
```

### Tingkat kesulitan Mode Level

| Level | Game jawaban | Petunjuk | Pengecoh |
|---|---|---|---|
| 1 | Game yang dikenal hampir semua orang | Gambar, genre, platform | Acak |
| 2 | Game populer di kalangan gamer | Gambar, genre, platform | Acak |
| 3 | Game yang dikenal gamer | Gambar, genre | Genre sama |
| 4 | Game niche | Gambar | Genre sama |
| 5 | Game lama yang jarang dikenal | Gambar | Genre dan platform sama |

Soal pada setiap level selalu sama (jawaban ditentukan di `lib/model/level_config.dart`, pengecoh dipilih dengan seed tetap). Progres level disimpan di penyimpanan lokal perangkat.

## Teknologi dan Package

- Flutter dan Dart
- [`http`](https://pub.dev/packages/http) untuk permintaan HTTP ke API
- [`shared_preferences`](https://pub.dev/packages/shared_preferences) untuk menyimpan progres level dan skor terbaik

## Struktur Folder

```
lib/
├── main.dart
├── route_observer.dart
├── model/
│   ├── game.dart
│   ├── level_config.dart
│   └── quiz_question.dart
├── service/
│   ├── game_api.dart
│   └── progress_service.dart
├── screen/
│   ├── home_page.dart
│   ├── level_select_page.dart
│   ├── quiz_page.dart
│   ├── result_page.dart
│   └── level_result_page.dart
└── widget/
    ├── choice_button.dart
    └── error_view.dart
```

## Cara Menjalankan

1. Pasang Flutter SDK dan pastikan `flutter doctor` tidak menampilkan masalah.
2. Clone repositori ini, lalu masuk ke foldernya.
3. Unduh dependensi:
   ```
   flutter pub get
   ```
4. Hubungkan perangkat atau jalankan emulator Android.
5. Jalankan aplikasi:
   ```
   flutter run
   ```

Aplikasi membutuhkan koneksi internet untuk mengambil data game.

## Penulis

Ahmad Zakky Ilyas Fanani, NIM 240605110187, Kelas C
Teknik Informatika, UIN Maulana Malik Ibrahim Malang
