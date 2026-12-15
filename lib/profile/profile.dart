import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/colors.dart';
import 'package:voice_vision/profile/actionbutton.dart';
import 'package:voice_vision/profile/profile_feild.dart';
import 'package:voice_vision/profile/title.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colorss.primaryColor,
      appBar: AppBar(
        backgroundColor: Colorss.gray,
        foregroundColor: Colorss.blue,
        centerTitle: true,
        title: LocalizedText(
          AppLocalizations.of(context)!.message052,
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 110),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 43,
                backgroundColor: Colorss.blue,
                child: CircleAvatar(
                  radius: 39,
                  backgroundColor: Colorss.primaryColor,
                  child: Icon(Icons.person, size: 48, color: Colorss.blue),
                ),
              ),
              const SizedBox(height: 12),
              LocalizedText(
                'Mohamed Nabil',
                style: TextStyle(
                  color: Colorss.blue2,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 18),
              Title1(title: AppLocalizations.of(context)!.message083),
              const SizedBox(height: 8),
              profileCard(
                children: [
                  ProfileField(
                    icon: Icons.person_outline,
                    label: AppLocalizations.of(context)!.message084,
                    value: 'Mohamed Nabil',
                  ),
                  Divider(height: 1),
                  ProfileField(
                    icon: Icons.email_outlined,
                    label: AppLocalizations.of(context)!.message085,
                    value: 'mohamednabil@example.com',
                  ),
                  Divider(height: 1),
                  ProfileField(
                    icon: Icons.phone_outlined,
                    label: AppLocalizations.of(context)!.message086,
                    value: '+20 11 45687921',
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Title1(title: AppLocalizations.of(context)!.message087),
              const SizedBox(height: 8),
              profileCard(
                childPadding: 14,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Colorss.redBackground,
                        child: Icon(Icons.person, color: Colorss.blue),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LocalizedText(
                              'Sarah Mohamed',
                              style: TextStyle(
                                color: Colorss.blue2,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            LocalizedText(
                              AppLocalizations.of(context)!.message088,
                              style: TextStyle(
                                color: Colorss.blue1,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 20,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.phone, size: 17, color: Colorss.blue1),
                      SizedBox(width: 8),
                      LocalizedText(
                        '+20 11 54889258',
                        style: TextStyle(color: Colorss.blue2, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LocalizedText(
                    AppLocalizations.of(context)!.message089,
                    style: TextStyle(color: Colorss.blue1, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              actionButton(
                icon: Icons.phone,
                label: AppLocalizations.of(context)!.message090,
                color: Colorss.blue,
                onTap: () {},
              ),
              const SizedBox(height: 10),
              actionButton(
                icon: Icons.group_outlined,
                label: AppLocalizations.of(context)!.message091,
                color: Colorss.gray,
                foregroundColor: Colorss.blue2,
                onTap: () {},
              ),
              const SizedBox(height: 12),
              actionButton(
                icon: Icons.check_circle,
                label: AppLocalizations.of(context)!.message092,
                color: Colorss.blue,
                onTap: () {},
              ),
              const SizedBox(height: 12),
              actionButton(
                icon: Icons.logout,
                label: AppLocalizations.of(context)!.message093,
                color: Colorss.redBackground,
                foregroundColor: Colorss.red,
                onTap: () => context.go('/login'),
              ),
            ],
          ),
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
    );
  }
}
