import 'package:flutter/material.dart';

Widget itemCard({
  required IconData icon,
  required String title,
  required String subtitle,
}) {
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: const Color(0xffF0F3FF),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        CircleAvatar(
          radius: 19,
          backgroundColor: const Color(0xffDFE7FF),
          child: Icon(icon, color: const Color(0xff344B83)),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),

        CircleAvatar(
          radius: 17,
          backgroundColor: const Color(0xffE3EAFF),
          child: IconButton(
            padding: EdgeInsets.zero,
            iconSize: 17,
            icon: const Icon(Icons.play_arrow),
            color: const Color(0xff5473AA),
            onPressed: () {},
          ),
        ),
      ],
    ),
  );
}
