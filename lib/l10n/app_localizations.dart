import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  String get bookCatalog;

  String get addBook;

  String get delete;

  String get title;

  String get author;

  String get readingStatus;

  String get notRead;

  String get read;

  String get location;

  String get darkMode;

  String get lightMode;

  String get enterBookTitle;

  String get enterAuthorName;

  String get enterApp;

  String get welcomeSubtitle;

  String get bookDetail;

  String get summaryAndSettings;

  String get statistics;

  String get totalBooks;

  String get settings;

  String get language;

  String get indonesian;

  String get english;

  String get studentProfile;

  String get getCurrentLocation;

  String get saveBook;

  String get toggleReadingStatus;

  String get markAsRead;

  String get markAsUnread;

  String get emptyTitleError;

  String get emptyAuthorError;

  String get bookAddedSuccess;

  String get bookDeletedSuccess;

  String get statusUpdatedSuccess;

  String get noBooksFound;

  String get coordinates;

  String get locationAcquired;

  String get locationFallbackUsed;

  String get catalogTab;

  String get summaryTab;

  String get deleteConfirmationTitle;

  String get deleteConfirmationMessage;

  String get cancel;

  String get refresh;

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
