# ResepKu

Project Praktikum Aplikasi Mobile (DIF61145) Kelas B, Departemen Informatika FTI Universitas Andalas.
Satu project ini dipakai dari Modul 6 sampai Modul 10.

Unit test (Modul 8 Latihan 3): `flutter test test/recipe_service_test.dart`

- Nama: Arkan Ubaidillah Warman
- NIM: 2411537001
- Dosen: Arifan Rahman, M.Kom.

## Riwayat per langkah (git tag)

| Tag | Isi |
|-----|-----|
| `modul6-A` | Bagian A: Home, Detail, jumlah porsi dengan setState() (Checkpoint 1) |
| `modul6-B` | Bagian B: eksperimen favorit dengan state lokal di RecipeTile |
| `modul6-C` | Bagian C: favorit dengan Provider, badge, halaman Favorit (Checkpoint 2) |
| `modul6-analisis3` | Pertanyaan analisis 3: provider dipindah ke HomePage (sengaja error) |
| `modul6-latihan1` | Latihan 1: tema gelap dan terang |
| `modul6-latihan2` | Latihan 2: hapus semua favorit (versi akhir Modul 6) |
| `modul7-A` | Modul 7 Bagian A: asset, font Poppins, logo di AppBar (Checkpoint 1) |
| `modul7-B` | Modul 7 Bagian B: RecipeImage dan ListView.builder (Checkpoint 2) |
| `modul7-C` | Modul 7 Bagian C: GridView dan tombol ganti tampilan |
| `modul7-D` | Modul 7 Bagian D: foto di halaman detail (Checkpoint 3) |
| `modul7-latihan1` | Modul 7 Latihan 1: filter cuisine |
| `modul7-latihan2` | Modul 7 Latihan 2: halaman Favorit lebih rapi |
| `modul7-latihan3` | Modul 7 Latihan 3 (bonus): SliverAppBar dan cached_network_image |
| `modul8-A` | Modul 8 Bagian A: package http dan Recipe.fromJson |
| `modul8-B` | Modul 8 Bagian B: RecipeService, FutureBuilder, ErrorView (Checkpoint 1 dan 2) |
| `modul8-C` | Modul 8 Bagian C: POST resep baru (Checkpoint 3, tabel uji D.1) |
| `modul8-latihan1` | Modul 8 Latihan 1: pencarian resep |
| `modul8-latihan2` | Modul 8 Latihan 2: ubah nama (PUT) dan hapus (DELETE) |
| `modul8-latihan3` | Modul 8 Latihan 3 (bonus): unit test dengan MockClient |
| `modul9-A` | Modul 9 Bagian A: SettingsProvider (SharedPreferencesAsync) (Checkpoint 1) |
| `modul9-B` | Modul 9 Bagian B: favorit di SQLite versi 1 (Checkpoint 2) |
| `modul9-C` | Modul 9 Bagian C: catatan pribadi dan migrasi versi 2 (Checkpoint 3) |
| `modul9-D` | Modul 9 Bagian D: widget test dan unit test |
| `modul9-latihan1` | Modul 9 Latihan 1: urutan favorit tersimpan |
| `modul9-latihan2` | Modul 9 Latihan 2: hapus semua favorit |
| `modul9-latihan3` | Modul 9 Latihan 3 (bonus): migrasi versi 3 (cooked_count) |
| `modul10-A` | Modul 10 Bagian A: Hero foto resep dan ikon favorit beranimasi (Checkpoint 1) |
| `modul10-B` | Modul 10 Bagian B: login Firebase Authentication, AuthGate, tombol Keluar (Checkpoint 2) |
| `modul10-C` | Modul 10 Bagian C: izin INTERNET, ikon, versi 1.0.0+10, signing rilis (Checkpoint 3) |
| `modul10-D` | Modul 10 Bagian D: FakeAuthService, widget test login, unit test pesan error |
| `modul10-latihan1` | Modul 10 Latihan 1: lupa password |
| `modul10-latihan2` | Modul 10 Latihan 2: ketuk dua kali foto untuk favorit |
| `modul10-latihan3` | Modul 10 Latihan 3 (bonus, branch `latihan3-firestore`): favorit per akun di Cloud Firestore |

Untuk membuka kondisi aplikasi di satu langkah: `git checkout <tag>` lalu `flutter run`.
Kembali ke versi terbaru: `git checkout main`.

## Menjalankan

```
flutter pub get
flutter run
```
