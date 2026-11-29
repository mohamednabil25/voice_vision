import 'package:flutter/material.dart';
import 'package:voice_vision/colors.dart';
import 'package:voice_vision/Homescrren/homescreen.dart';
import 'package:voice_vision/welcomepage/first_page.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Voice Vision',
      theme: ThemeData(scaffoldBackgroundColor: Colorss.gray),
      home: WelcomeScreen(),
    ),
  );
}
