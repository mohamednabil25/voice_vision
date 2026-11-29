import 'package:flutter/material.dart';
import 'package:voice_vision/colors.dart';

class Read_page extends StatelessWidget {
  const Read_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorss.primaryColor,
        title: Text(
          'Reading Text',
          style: TextStyle(
            color: Colorss.blue2,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(child: const Text('Reading_Text_Page')),
    );
  }
}
