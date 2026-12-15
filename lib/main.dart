import 'package:flutter/material.dart';
import 'package:voice_vision/app_language.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/core/routing/app_router.dart';
import 'package:provider/provider.dart';
import 'package:voice_vision/features/settings/providers/settings_provider.dart';
import 'package:voice_vision/core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppLanguage.loadSavedLanguage();
  final settings = SettingsProvider();
  await settings.load();
  runApp(ChangeNotifierProvider.value(value: settings, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, _) => ValueListenableBuilder<Locale>(
        valueListenable: AppLanguage.locale,
        builder: (context, locale, _) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: settings.highContrast
              ? ThemeData(
                  useMaterial3: true,
                  brightness: Brightness.dark,
                  colorScheme: const ColorScheme.highContrastDark(
                    primary: Colors.white,
                    secondary: Colors.yellow,
                  ),
                )
              : AppTheme.lightTheme.copyWith(
                  elevatedButtonTheme: ElevatedButtonThemeData(
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(88, settings.largeButtons ? 56 : 40),
                    ),
                  ),
                  textButtonTheme: TextButtonThemeData(
                    style: TextButton.styleFrom(
                      minimumSize: Size(64, settings.largeButtons ? 56 : 40),
                    ),
                  ),
                ),
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: TextScaler.linear(settings.textScaleValue),
              ),
              child: child!,
            );
          },
          routerConfig: AppRouter.router,
        ),
      ),
    );
  }
}
