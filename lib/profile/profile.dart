import 'package:flutter/material.dart';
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
        title: const Text(
          'Profile',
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
              const Text(
                'Mohamed Nabil',
                style: TextStyle(
                  color: Colorss.blue2,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 18),
              Title1(title: 'Personal Details'),
              const SizedBox(height: 8),
              profileCard(
                children: const [
                  ProfileField(
                    icon: Icons.person_outline,
                    label: 'FULL NAME',
                    value: 'Mohamed Nabil',
                  ),
                  Divider(height: 1),
                  ProfileField(
                    icon: Icons.email_outlined,
                    label: 'EMAIL ADDRESS',
                    value: 'mohamednabil@example.com',
                  ),
                  Divider(height: 1),
                  ProfileField(
                    icon: Icons.phone_outlined,
                    label: 'PHONE',
                    value: '+20 11 45687921',
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Title1(title: 'Primary Caregiver Linked'),
              const SizedBox(height: 8),
              profileCard(
                childPadding: 14,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Colorss.red,
                        child: Icon(Icons.person, color: Colorss.blue),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sarah Mohamed',
                              style: TextStyle(
                                color: Colorss.blue2,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'Caregiver',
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
                  const Row(
                    children: [
                      Icon(Icons.phone, size: 17, color: Colorss.blue1),
                      SizedBox(width: 8),
                      Text(
                        '+20 11 54889258',
                        style: TextStyle(color: Colorss.blue2, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Active & Connected - Receives SOS alerts',
                    style: TextStyle(color: Colorss.blue1, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              actionButton(
                icon: Icons.phone,
                label: 'Call Sarah Now',
                color: Colorss.blue,
                onTap: () {},
              ),
              const SizedBox(height: 10),
              actionButton(
                icon: Icons.group_outlined,
                label: 'Caregiver Permissions',
                color: Colorss.gray,
                foregroundColor: Colorss.blue2,
                onTap: () {},
              ),
              const SizedBox(height: 12),
              actionButton(
                icon: Icons.check_circle,
                label: 'Save Profile Changes',
                color: Colorss.blue,
                onTap: () {},
              ),
              const SizedBox(height: 12),
              actionButton(
                icon: Icons.logout,
                label: 'Log Out of Voice Vision',
                color: Colorss.red,
                foregroundColor: const Color(0xFF8A1C13),
                onTap: () {},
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
