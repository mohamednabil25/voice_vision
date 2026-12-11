import 'package:flutter/widgets.dart';

class AppLanguage {
  AppLanguage._();

  static final ValueNotifier<Locale> locale =
      ValueNotifier<Locale>(const Locale('en'));

  static void toggle() {
    locale.value = locale.value.languageCode == 'en'
        ? const Locale('ar')
        : const Locale('en');
  }
}
