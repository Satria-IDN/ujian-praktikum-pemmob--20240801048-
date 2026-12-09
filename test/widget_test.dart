import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ujian_praktikum/config.dart';
import 'package:ujian_praktikum/l10n/app_localizations.dart';
import 'package:ujian_praktikum/models/book.dart';
import 'package:ujian_praktikum/pages/halaman_katalog.dart';

void main() {
  testWidgets(
    'AppBar menampilkan NIM 20240801048 dan tombol tambah buku tersedia',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('id'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: HalamanKatalog(
            isDarkMode: false,
            currentLocale: const Locale('id'),
            onToggleTheme: () {},
            onChangeLocale: (_) {},
            initialBooks: const [
              Book(
                id: 1,
                title: 'Laskar Pelangi - 20240801048',
                author: 'Andrea Hirata',
                isRead: false,
              ),
            ],
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Katalog Buku - ${AppConfig.studentNim}'),
        findsOneWidget,
      );
      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    },
  );
}
