// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get bookCatalog => 'Book Catalog';

  @override
  String get addBook => 'Add Book';

  @override
  String get delete => 'Delete';

  @override
  String get title => 'Title';

  @override
  String get author => 'Author';

  @override
  String get readingStatus => 'Reading Status';

  @override
  String get notRead => 'Not Read';

  @override
  String get read => 'Read';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get enterBookTitle => 'Enter book title';

  @override
  String get enterAuthorName => 'Enter author name';

  @override
  String get enterApp => 'Enter Application';

  @override
  String get welcomeSubtitle =>
      'Manage the book collection you own or want to read easily.';

  @override
  String get bookDetail => 'Book Detail';

  @override
  String get summaryAndSettings => 'Summary & Settings';

  @override
  String get statistics => 'Reading Statistics';

  @override
  String get totalBooks => 'Total Books';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get english => 'English';

  @override
  String get studentProfile => 'Student Profile';

  @override
  String get getCurrentLocation => 'Get Current Location (LBS)';

  @override
  String get saveBook => 'Save Book';

  @override
  String get toggleReadingStatus => 'Toggle Reading Status';

  @override
  String get markAsRead => 'Mark as Read';

  @override
  String get markAsUnread => 'Mark as Not Read';

  @override
  String get emptyTitleError => 'Book title cannot be empty';

  @override
  String get emptyAuthorError => 'Author name cannot be empty';

  @override
  String get bookAddedSuccess => 'Book added successfully';

  @override
  String get bookDeletedSuccess => 'Book deleted successfully';

  @override
  String get statusUpdatedSuccess => 'Reading status updated successfully';

  @override
  String get noBooksFound => 'No books in collection yet';

  @override
  String get coordinates => 'Coordinates';

  @override
  String get locationAcquired => 'Location acquired successfully';

  @override
  String get locationFallbackUsed =>
      'Location permission denied, using campus fallback coordinates';

  @override
  String get catalogTab => 'Catalog';

  @override
  String get summaryTab => 'Summary';

  @override
  String get deleteConfirmationTitle => 'Delete Book';

  @override
  String get deleteConfirmationMessage =>
      'Are you sure you want to delete this book?';

  @override
  String get cancel => 'Cancel';

  @override
  String get refresh => 'Refresh';

  @override
  String get loadingData => 'Loading book data...';
}
