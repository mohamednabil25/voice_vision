import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/app_language.dart';
import 'package:voice_vision/Emergency/Emergency.dart';
import 'package:voice_vision/face/Face.dart';
import 'package:voice_vision/reading/Read.dart';
import 'package:voice_vision/Homescrren/Safety.dart';
import 'package:voice_vision/Homescrren/Top_bar.dart';
import 'package:voice_vision/Homescrren/Welcom.dart';
import 'package:voice_vision/colors.dart';
import 'package:voice_vision/currency/currency2.dart';
import 'package:voice_vision/object_detect/object.dart';
import 'package:voice_vision/profile/profile.dart';
import 'package:voice_vision/object_detect/smallobject.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: AppLanguage.locale,
      builder: (context, _, __) => _buildHome(context),
    );
  }

  Widget _buildHome(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: height * 0.16,
              child: DrawerHeader(
                decoration: BoxDecoration(color: Colorss.blue),

                child: LocalizedText(
                  'Voice Vision',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: LocalizedText(AppLocalizations.of(context)!.message051),
              onTap: () {
                Navigator.pop(context);
                context.push('/user/settings');
              },
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: LocalizedText(AppLocalizations.of(context)!.message052),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfilePage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: LocalizedText(AppLocalizations.of(context)!.message053),
              onTap: AppLanguage.toggle,
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SizedBox(
        width: width * 0.18,
        height: height * 0.1,
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colorss.blue,
          shape: CircleBorder(),
          elevation: 5,
          child: Icon(Icons.mic, color: Colors.white, size: 30),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Top_bar(),
              SizedBox(height: height * 0.02),
              Welcom(),
              SizedBox(height: height * 0.02),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LocalizedText(
                    AppLocalizations.of(context)!.message054,
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Colorss.blue2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LocalizedText(
                    AppLocalizations.of(context)!.message055,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colorss.blue1,
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.02),
              EmergencyCard(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EmergencyPage()),
                  );
                },
              ),
              SizedBox(height: height * 0.02),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SmallFeatureCard(
                        icon: Icons.payments_outlined,
                        title: AppLocalizations.of(context)!.message056,
                        subtitle: AppLocalizations.of(context)!.message057,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CurrencyDetectionScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    Expanded(
                      child: SmallFeatureCard(
                        icon: Icons.center_focus_strong_outlined,
                        title: AppLocalizations.of(context)!.message058,
                        subtitle: AppLocalizations.of(context)!.message059,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ObjectDetectionScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.02),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SmallFeatureCard(
                        icon: Icons.description,
                        title: AppLocalizations.of(context)!.message060,
                        subtitle: AppLocalizations.of(context)!.message061,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReadScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    Expanded(
                      child: SmallFeatureCard(
                        icon: Icons.person,
                        title: AppLocalizations.of(context)!.message049,
                        subtitle: AppLocalizations.of(context)!.message062,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Face_page(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
