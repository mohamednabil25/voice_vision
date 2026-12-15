import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voice_vision/app_language.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:voice_vision/features/settings/providers/settings_provider.dart';
import 'package:voice_vision/Homescrren/homescreen.dart';
import 'package:voice_vision/main.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppLanguage.loadSavedLanguage();
  });

  testWidgets('user can open settings and change the app language', (
    tester,
  ) async {
    final settings = SettingsProvider();
    await settings.load();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(value: settings, child: const MyApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Choose a role for temporary testing'), findsOneWidget);
    await tester.tap(find.text('Continue with selected role (temporary)'));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.byType(HomeScreen))).brightness,
      Brightness.light,
    );
    expect(
      Theme.of(tester.element(find.byType(HomeScreen))).colorScheme.primary,
      AppColors.primary,
    );

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Language Selection'), findsOneWidget);

    await tester.tap(find.text('(العربية) Arabic'));
    await tester.pumpAndSettle();
    expect(AppLanguage.locale.value.languageCode, 'ar');
    expect(find.text('اختيار اللغة'), findsOneWidget);

    settings.dispose();
  });
}
