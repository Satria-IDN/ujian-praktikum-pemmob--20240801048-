import 'package:material_ui/material_ui.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';

class HalamanSplash extends StatelessWidget {
  const HalamanSplash({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.menu_book_rounded, size: 88, color: colors.primary),
              const SizedBox(height: 16),
              Text(
                l10n.bookCatalog,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(l10n.welcomeSubtitle, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        AppConfig.studentName,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text('NIM: ${AppConfig.studentNim}'),
                      Text(AppConfig.studentCampus),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(l10n.enterApp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
