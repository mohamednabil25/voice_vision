import 'package:flutter/material.dart';
import 'package:voice_vision/colors.dart';

class Title1 extends StatelessWidget {
  String title;
  Title1({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colorss.blue2,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const Text(
          'Tap card to voice edit',
          style: TextStyle(color: Colorss.blue1, fontSize: 10),
        ),
      ],
    );
  }
}
