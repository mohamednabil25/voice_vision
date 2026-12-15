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
        Container(
          //width: width * 0.12,
          // height: height * 0.06,
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsetsDirectional.only(start: 4, top: 6),
          decoration: const BoxDecoration(
            color: Colorss.blue,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(
              Icons.remove_red_eye_outlined,
              color: Colorss.primaryColor,
              size: 30,
            ),
            onPressed: () {},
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
