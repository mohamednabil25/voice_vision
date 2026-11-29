import 'package:flutter/material.dart';
import 'package:voice_vision/colors.dart';

class Emergency_page extends StatelessWidget {
  const Emergency_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorss.primaryColor,
        title: Text(
          'Emergency Services',
          style: TextStyle(
            color: Colorss.blue2,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(child: const Text('Emergency_Services_Page')),
    );
  }
}
