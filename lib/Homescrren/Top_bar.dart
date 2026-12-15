import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/colors.dart';

class Top_bar extends StatelessWidget {
  const Top_bar({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Row(
      children: [
        SizedBox(
          width: width * 0.12,
          height: height * 0.06,
          child: ClipOval(
            child: Container(
              color: const Color(0xFFE2E8EF),
              alignment: Alignment.center,
              child: Image.asset(
                'assets/logos/userLogo.png',
                width: width * 0.12,
                height: height * 0.06,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        SizedBox(width: width * 0.04),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LocalizedText(
              'VOICE VISION',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colorss.blue1,
              ),
            ),
            LocalizedText(
              AppLocalizations.of(context)!.message065,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colorss.blue2,
              ),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          onPressed: () {
            Scaffold.of(context).openEndDrawer();
          },
          icon: const Icon(Icons.menu, color: Colorss.blue1, size: 30),
        ),
      ],
    );
  }
}
