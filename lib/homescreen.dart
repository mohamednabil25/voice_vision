import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const LocalizedText('Home Screen')),
      body: Center(child: LocalizedText('Welcome to the Home Screen!')),
    );
  }
}
