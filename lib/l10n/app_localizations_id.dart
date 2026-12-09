// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get bookCatalog => 'Katalog Buku';

  @override
  String get addBook => 'Tambah Buku';

  @override
  String get delete => 'Hapus';

  @override
  String get title => 'Judul';

  @override
  String get author => 'Penulis';

  @override
  String get readingStatus => 'Status Baca';

  @override
  String get notRead => 'Belum Dibaca';

  @override
  String get read => 'Sudah Dibaca';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get lightMode => 'Mode Terang';

  @override
  String get enterBookTitle => 'Masukkan judul buku';

  @override
  String get enterAuthorName => 'Masukkan nama penulis';

  @override
  String get enterApp => 'Masuk ke Aplikasi';

  @override
  String get welcomeSubtitle =>
      'Kelola koleksi buku yang dimiliki atau ingin dibaca dengan mudah.';

  @override
  String get bookDetail => 'Detail Buku';

  @override
  String get summaryAndSettings => 'Ringkasan & Pengaturan';

  @override
  String get statistics => 'Statistik Baca';

  @override
  String get totalBooks => 'Total Buku';

  @override
  String get settings => 'Pengaturan';

  @override
  String get language => 'Bahasa';

  @override
  String get indonesian => 'Indonesia';

  @override
  String get english => 'Inggris';

  @override
  String get studentProfile => 'Profil Mahasiswa';

  @override
  String get getCurrentLocation => 'Ambil Titik Lokasi (LBS)';

  @override
  String get saveBook => 'Simpan Buku';

  @override
  String get toggleReadingStatus => 'Ubah Status Baca';

  @override
  String get markAsRead => 'Tandai Sudah Dibaca';

  @override
  String get markAsUnread => 'Tandai Belum Dibaca';

  @override
  String get emptyTitleError => 'Judul buku tidak boleh kosong';

  @override
  String get emptyAuthorError => 'Nama penulis tidak boleh kosong';

  @override
  String get bookAddedSuccess => 'Buku berhasil ditambahkan';

  @override
  String get bookDeletedSuccess => 'Buku berhasil dihapus';

  @override
  String get statusUpdatedSuccess => 'Status baca berhasil diperbarui';

  @override
  String get noBooksFound => 'Belum ada koleksi buku';

  @override
  String get coordinates => 'Koordinat';

  @override
  String get locationAcquired => 'Lokasi berhasil diambil';

  @override
  String get locationFallbackUsed =>
      'Izin lokasi ditolak, menggunakan koordinat fallback kampus';

  @override
  String get catalogTab => 'Katalog';

  @override
  String get summaryTab => 'Ringkasan';

  @override
  String get deleteConfirmationTitle => 'Hapus Buku';

  @override
  String get deleteConfirmationMessage =>
      'Apakah Anda yakin ingin menghapus buku ini?';

  @override
  String get cancel => 'Batal';

  @override
  String get refresh => 'Muat Ulang';

  @override
  String get loadingData => 'Memuat data buku...';
}
