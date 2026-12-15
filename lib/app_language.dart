import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguage {
  AppLanguage._();

  static final ValueNotifier<Locale> locale = ValueNotifier<Locale>(
    const Locale('en'),
  );

  static const String _languagePreferenceKey = 'appLanguage';

  static Future<void> loadSavedLanguage() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final savedLanguage = preferences.getString(_languagePreferenceKey);
      if (savedLanguage == 'en' || savedLanguage == 'ar') {
        locale.value = Locale(savedLanguage!);
        return;
      }

      // Migrate the language preference used by the imported settings screen.
      final legacyLanguage = preferences.getString('language');
      if (legacyLanguage == 'English' || legacyLanguage == 'Arabic') {
        locale.value = Locale(legacyLanguage == 'Arabic' ? 'ar' : 'en');
        unawaited(_persistLanguage(legacyLanguage == 'Arabic' ? 'ar' : 'en'));
      }
    } catch (_) {
      // Keep English as the fallback if preferences are unavailable.
    }
  }

  static void setLanguage(String languageCode) {
    if (languageCode != 'en' && languageCode != 'ar') return;
    locale.value = Locale(languageCode);
    unawaited(_persistLanguage(languageCode));
  }

  static Future<void> _persistLanguage(String languageCode) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(_languagePreferenceKey, languageCode);
    } catch (_) {
      // The active locale still changes even if saving the preference fails.
    }
  }

  static void toggle() {
    setLanguage(locale.value.languageCode == 'en' ? 'ar' : 'en');
  }
}
