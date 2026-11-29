import 'package:flutter/material.dart';
import 'package:voice_vision/colors.dart';

class Currency_page extends StatelessWidget {
  const Currency_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorss.primaryColor,
        title: Text(
          'Currency',
          style: TextStyle(
            color: Colorss.blue2,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(child: const Text('Currency_Page')),
    );
  }
}
