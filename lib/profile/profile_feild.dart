import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/colors.dart';

class ProfileField extends StatelessWidget {
  const ProfileField({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colorss.blue2),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText(
                  label,
                  style: const TextStyle(
                    color: Colorss.blue1,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                LocalizedText(
                  value,
                  style: const TextStyle(
                    color: Colorss.blue2,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.mic_none, color: Colorss.blue2, size: 20),
        ],
      ),
    );
  }
}

Widget profileCard({required List<Widget> children, double childPadding = 12}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(vertical: childPadding),
    decoration: BoxDecoration(
      color: Colorss.primaryColor,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(children: children),
  );
}
