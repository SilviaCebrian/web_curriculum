import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:curriculum_web/theme/my_theme.dart';
import 'package:curriculum_web/pages/home_page.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:curriculum_web/l10n/app_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // En web, Flutter pinta en canvas: con la semántica activa el texto también
  // existe en el DOM (lectores de pantalla, buscadores que ejecutan JS).
  SemanticsBinding.instance.ensureSemantics();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.webTitle,
      debugShowCheckedModeBanner: false,
      theme: myTheme,
      localizationsDelegates: const [
        AppLocalizations.delegate, // Add this line
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''), // English, no country code
         Locale('es', ''), // Spanish, no country code
      ],
      home: const HomePage(),
    );
  }
}
