import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'config.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'pages/halaman_katalog.dart';
import 'pages/halaman_splash.dart';
import 'themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase init error: $e');
  }
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('id');

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void _changeLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Buku - ${AppConfig.studentNim}',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      locale: _locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      initialRoute: '/',
      routes: {
        '/': (_) => const HalamanSplash(),
        '/home': (_) => HalamanKatalog(
              isDarkMode: _themeMode == ThemeMode.dark,
              currentLocale: _locale,
              onToggleTheme: _toggleTheme,
              onChangeLocale: _changeLocale,
            ),
      },
    );
  }
}
