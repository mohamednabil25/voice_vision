import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/colors.dart';

class Face_page extends StatelessWidget {
  const Face_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorss.primaryColor,
        title: LocalizedText(
          AppLocalizations.of(context)!.message049,
          style: TextStyle(
            color: Colorss.blue2,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: LocalizedText(AppLocalizations.of(context)!.message050),
      ),
    );
  }
}
