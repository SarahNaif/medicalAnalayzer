import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'screens/home_screen.dart';
import 'screens/intro_screen.dart';
import 'screens/medical_history_screen.dart';
import 'screens/scan_result_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } on FirebaseException catch (e) {
    // iOS can auto-create [DEFAULT] before Dart init in some launch paths.
    if (e.code != 'duplicate-app') rethrow;
  }
  runApp(const MedicalAnalyzerApp());
}

class MedicalAnalyzerApp extends StatefulWidget {
  const MedicalAnalyzerApp({super.key});

  @override
  State<MedicalAnalyzerApp> createState() => _MedicalAnalyzerAppState();
}

class _MedicalAnalyzerAppState extends State<MedicalAnalyzerApp> {
  final ValueNotifier<Locale> _localeNotifier =
      ValueNotifier<Locale>(const Locale('en'));

  @override
  Widget build(BuildContext context) {
    return AppLocaleScope(
      notifier: _localeNotifier,
      child: ValueListenableBuilder<Locale>(
        valueListenable: _localeNotifier,
        builder: (context, locale, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: locale,
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            title: '',
            theme: ThemeData(
              useMaterial3: true,
            ),
            initialRoute: '/',
            routes: {
              '/': (context) => const IntroScreen(),
              '/home': (context) => const HomeScreen(),
              '/medical-history': (context) => const MedicalHistoryScreen(),
              '/scan-result': (context) => const ScanResultScreen(),
            },
          );
        },
      ),
    );
  }
}
