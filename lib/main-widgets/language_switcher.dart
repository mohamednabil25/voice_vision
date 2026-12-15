import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/app_language.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key, this.foregroundColor});

  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: AppLanguage.locale,
      builder: (context, locale, child) {
        final isArabic = locale.languageCode == 'ar';

        return TextButton.icon(
          onPressed: AppLanguage.toggle,
          icon: Icon(Icons.language, color: foregroundColor),
          label: LocalizedText(
            isArabic ? 'English' : 'العربية',
            style: TextStyle(color: foregroundColor),
          ),
        );
      },
    );
  }
}
