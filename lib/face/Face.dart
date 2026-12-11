import 'package:flutter/material.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/app_language.dart';
import 'package:voice_vision/colors.dart';

class Face_page extends StatelessWidget {
  const Face_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorss.primaryColor,
        title: Text(
          AppLocalizations.of(context)!.message049,
          style: TextStyle(
            color: Colorss.blue2,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(child: Text(AppLocalizations.of(context)!.message050)),
    );
  }
}
