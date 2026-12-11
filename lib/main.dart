import 'package:flutter/material.dart';
import 'package:voice_vision/app_language.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/welcomepage/first_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: AppLanguage.locale,
      builder: (context, locale, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const WelcomeScreen(),
      ),
    );
  }
}
