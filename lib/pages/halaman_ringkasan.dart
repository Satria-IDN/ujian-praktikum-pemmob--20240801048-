import 'package:material_ui/material_ui.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';

class HalamanRingkasan extends StatelessWidget {
  final List<Book> books;
  final bool isDarkMode;
  final Locale currentLocale;
  final VoidCallback onToggleTheme;
  final ValueChanged<Locale> onChangeLocale;

  const HalamanRingkasan({
    super.key,
    required this.books,
    required this.isDarkMode,
    required this.currentLocale,
    required this.onToggleTheme,
    required this.onChangeLocale,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final readCount = Book.countReadBooks(books);
    final unreadCount = Book.countUnreadBooks(books);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          l10n.statistics,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _KartuStatistik(label: l10n.read, count: readCount)),
            const SizedBox(width: 10),
            Expanded(
              child: _KartuStatistik(label: l10n.notRead, count: unreadCount),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          l10n.settings,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(l10n.language),
                trailing: SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'id', label: Text('ID')),
                    ButtonSegment(value: 'en', label: Text('EN')),
                  ],
                  selected: {currentLocale.languageCode},
                  onSelectionChanged: (selection) {
                    onChangeLocale(Locale(selection.first));
                  },
                ),
              ),
              SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: Text(l10n.darkMode),
                value: isDarkMode,
                onChanged: (_) => onToggleTheme(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          l10n.studentProfile,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        const Card(
          child: ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text(AppConfig.studentName),
            subtitle: Text(
              'NIM: ${AppConfig.studentNim}\n${AppConfig.studentCampus}',
            ),
          ),
        ),
      ],
    );
  }
}

class _KartuStatistik extends StatelessWidget {
  final String label;
  final int count;

  const _KartuStatistik({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              '$count',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
