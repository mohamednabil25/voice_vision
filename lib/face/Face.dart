import 'package:flutter/material.dart';
import 'package:voice_vision/colors.dart';

class Face_page extends StatelessWidget {
  const Face_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorss.primaryColor,
        title: Text(
          'Face Recognition',
          style: TextStyle(
            color: Colorss.blue2,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(child: const Text('Face_Recognition_Page')),
    );
  }
}
