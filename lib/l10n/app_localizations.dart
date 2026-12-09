import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @bookCatalog.
  ///
  /// In id, this message translates to:
  /// **'Katalog Buku'**
  String get bookCatalog;

  /// No description provided for @addBook.
  ///
  /// In id, this message translates to:
  /// **'Tambah Buku'**
  String get addBook;

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @title.
  ///
  /// In id, this message translates to:
  /// **'Judul'**
  String get title;

  /// No description provided for @author.
  ///
  /// In id, this message translates to:
  /// **'Penulis'**
  String get author;

  /// No description provided for @readingStatus.
  ///
  /// In id, this message translates to:
  /// **'Status Baca'**
  String get readingStatus;

  /// No description provided for @notRead.
  ///
  /// In id, this message translates to:
  /// **'Belum Dibaca'**
  String get notRead;

  /// No description provided for @read.
  ///
  /// In id, this message translates to:
  /// **'Sudah Dibaca'**
  String get read;

  /// No description provided for @location.
  ///
  /// In id, this message translates to:
  /// **'Lokasi'**
  String get location;

  /// No description provided for @darkMode.
  ///
  /// In id, this message translates to:
  /// **'Mode Gelap'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In id, this message translates to:
  /// **'Mode Terang'**
  String get lightMode;

  /// No description provided for @enterBookTitle.
  ///
  /// In id, this message translates to:
  /// **'Masukkan judul buku'**
  String get enterBookTitle;

  /// No description provided for @enterAuthorName.
  ///
  /// In id, this message translates to:
  /// **'Masukkan nama penulis'**
  String get enterAuthorName;

  /// No description provided for @enterApp.
  ///
  /// In id, this message translates to:
  /// **'Masuk ke Aplikasi'**
  String get enterApp;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Kelola koleksi buku yang dimiliki atau ingin dibaca dengan mudah.'**
  String get welcomeSubtitle;

  /// No description provided for @bookDetail.
  ///
  /// In id, this message translates to:
  /// **'Detail Buku'**
  String get bookDetail;

  /// No description provided for @summaryAndSettings.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan & Pengaturan'**
  String get summaryAndSettings;

  /// No description provided for @statistics.
  ///
  /// In id, this message translates to:
  /// **'Statistik Baca'**
  String get statistics;

  /// No description provided for @totalBooks.
  ///
  /// In id, this message translates to:
  /// **'Total Buku'**
  String get totalBooks;

  /// No description provided for @settings.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In id, this message translates to:
  /// **'Bahasa'**
  String get language;

  /// No description provided for @indonesian.
  ///
  /// In id, this message translates to:
  /// **'Indonesia'**
  String get indonesian;

  /// No description provided for @english.
  ///
  /// In id, this message translates to:
  /// **'Inggris'**
  String get english;

  /// No description provided for @studentProfile.
  ///
  /// In id, this message translates to:
  /// **'Profil Mahasiswa'**
  String get studentProfile;

  /// No description provided for @getCurrentLocation.
  ///
  /// In id, this message translates to:
  /// **'Ambil Titik Lokasi (LBS)'**
  String get getCurrentLocation;

  /// No description provided for @saveBook.
  ///
  /// In id, this message translates to:
  /// **'Simpan Buku'**
  String get saveBook;

  /// No description provided for @toggleReadingStatus.
  ///
  /// In id, this message translates to:
  /// **'Ubah Status Baca'**
  String get toggleReadingStatus;

  /// No description provided for @markAsRead.
  ///
  /// In id, this message translates to:
  /// **'Tandai Sudah Dibaca'**
  String get markAsRead;

  /// No description provided for @markAsUnread.
  ///
  /// In id, this message translates to:
  /// **'Tandai Belum Dibaca'**
  String get markAsUnread;

  /// No description provided for @emptyTitleError.
  ///
  /// In id, this message translates to:
  /// **'Judul buku tidak boleh kosong'**
  String get emptyTitleError;

  /// No description provided for @emptyAuthorError.
  ///
  /// In id, this message translates to:
  /// **'Nama penulis tidak boleh kosong'**
  String get emptyAuthorError;

  /// No description provided for @bookAddedSuccess.
  ///
  /// In id, this message translates to:
  /// **'Buku berhasil ditambahkan'**
  String get bookAddedSuccess;

  /// No description provided for @bookDeletedSuccess.
  ///
  /// In id, this message translates to:
  /// **'Buku berhasil dihapus'**
  String get bookDeletedSuccess;

  /// No description provided for @statusUpdatedSuccess.
  ///
  /// In id, this message translates to:
  /// **'Status baca berhasil diperbarui'**
  String get statusUpdatedSuccess;

  /// No description provided for @noBooksFound.
  ///
  /// In id, this message translates to:
  /// **'Belum ada koleksi buku'**
  String get noBooksFound;

  /// No description provided for @coordinates.
  ///
  /// In id, this message translates to:
  /// **'Koordinat'**
  String get coordinates;

  /// No description provided for @locationAcquired.
  ///
  /// In id, this message translates to:
  /// **'Lokasi berhasil diambil'**
  String get locationAcquired;

  /// No description provided for @locationFallbackUsed.
  ///
  /// In id, this message translates to:
  /// **'Izin lokasi ditolak, menggunakan koordinat fallback kampus'**
  String get locationFallbackUsed;

  /// No description provided for @catalogTab.
  ///
  /// In id, this message translates to:
  /// **'Katalog'**
  String get catalogTab;

  /// No description provided for @summaryTab.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan'**
  String get summaryTab;

  /// No description provided for @deleteConfirmationTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus Buku'**
  String get deleteConfirmationTitle;

  /// No description provided for @deleteConfirmationMessage.
  ///
  /// In id, this message translates to:
  /// **'Apakah Anda yakin ingin menghapus buku ini?'**
  String get deleteConfirmationMessage;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @refresh.
  ///
  /// In id, this message translates to:
  /// **'Muat Ulang'**
  String get refresh;

  /// No description provided for @loadingData.
  ///
  /// In id, this message translates to:
  /// **'Memuat data buku...'**
  String get loadingData;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
