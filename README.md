# Ujian Praktikum - Katalog Buku

- **Nama:** Satria Wijaya
- **NIM:** 20240801048
- **Kategori NIM:** Genap
- **Paket Soal:** Paket 1
- **Kampus:** Universitas Esa Unggul Bekasi

## Ketentuan NIM Genap
- **AppBar:** `[Judul] - 20240801048` + tombol switch Light/Dark Mode
- **Layout Katalog:** `GridView` 2 kolom
- **Tema:** Biru & Indigo (`lightTheme` dan `darkTheme`)
- **Bahasa Default:** Indonesia (`app_id.arb`) dengan opsi Inggris (`app_en.arb`)
- **POST Data:** Otomatis menyertakan NIM (`20240801048`) pada judul

## 5 Halaman Inti
1. `lib/pages/halaman_splash.dart` — Halaman Splash / Onboarding (identitas mahasiswa & tombol masuk)
2. `lib/pages/halaman_katalog.dart` — Halaman Utama Katalog Buku (GridView 2 kolom, sinkronisasi Firestore & API, hapus buku, FAB tambah)
3. `lib/pages/halaman_tambah_buku.dart` — Halaman Tambah Buku Baru (validasi input, LBS `geolocator` + fallback kampus, `POST` + Firestore)
4. `lib/pages/halaman_detail_buku.dart` — Halaman Detail Buku (info lengkap, koordinat lokasi, tombol ubah status baca)
5. `lib/pages/halaman_ringkasan.dart` — Halaman Ringkasan & Pengaturan (statistik baca, pengubah bahasa ID/EN, Mode Gelap, profil mahasiswa)

## Pengujian (`flutter test`)
1. **Unit Test Model (`test/book_test.dart`):** Validasi `Book.fromJson` dan nilai default (`Penulis Demo {userId}`, `isRead = false`, `0.0, 0.0`).
2. **Unit Test Logika Status Baca (`test/book_test.dart`):** Uji perubahan status `isRead` (`false` ke `true`) dan perhitungan jumlah buku sudah/belum dibaca.
3. **Widget Test (`test/widget_test.dart`):** Uji judul AppBar memuat NIM `20240801048` dan tombol tambah buku (`FloatingActionButton`) pada halaman utama.

Output terminal:
```text
$ flutter test
00:11 +5: All tests passed!
```

## Laporan & Dokumentasi PDF
- **Laporan Ujian Praktikum (PDF):** [`docs/Satria Wijaya_20240801048_Paket 1.pdf`](docs/Satria%20Wijaya_20240801048_Paket%201.pdf)

## Build & Rilis APK
Build APK release:
```bash
flutter build apk --release
```

File APK hasil build release tersedia langsung di repositori ini:
- **File APK:** [`release/app-release.apk`](release/app-release.apk) (~54.0 MB)
- **Package Name:** `com.example.ujian_praktikum`
- **Versi:** `1.0.0+1`
