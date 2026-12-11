import 'package:flutter/material.dart';
import 'package:voice_vision/colors.dart';

Widget actionButton({
  required IconData icon,
  required String label,
  required Color color,
  required VoidCallback onTap,
  Color foregroundColor = Colorss.primaryColor,
}) {
  return SizedBox(
    width: double.infinity,
    height: 50,
    child: ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 20),
      label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: foregroundColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    ),
  );
}
