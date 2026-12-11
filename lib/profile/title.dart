import 'package:flutter/material.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/app_language.dart';
import 'package:voice_vision/colors.dart';

class Title1 extends StatelessWidget {
  String title;
  Title1({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            title,
            style: const TextStyle(
              color: Colorss.blue2,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
        ),
        const SizedBox(height: 3),
        Text(
          AppLocalizations.of(context)!.message094,
          style: TextStyle(color: Colorss.blue1, fontSize: 10),
        ),
      ],
    );
  }
}
