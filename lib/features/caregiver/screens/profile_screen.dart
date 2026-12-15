import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_vision/app_language.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const navy = Color(0xFF0B2948);
  static const background = Color(0xFFF5F7FA);

  String _name = 'Khaled Ahmed';
  String _email = 'khaledahmed@caregiver.org';
  String _phone = '011 5687 6945';
  String _language = AppLanguage.locale.value.languageCode == 'ar'
      ? 'Arabic'
      : 'English (US)';
  String _relationship = 'Family Caregiver';

  final String _caregiverId = '#CG-8829';

  // Edit profile dialog
  void _showEditProfileDialog() {
    final nameController = TextEditingController(text: _name);
    final emailController = TextEditingController(text: _email);
    final phoneController = TextEditingController(text: _phone);

    String selectedLanguage = _language;
    String selectedRelationship = _relationship;

    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),

              title: const Row(
                children: [
                  Icon(Icons.edit_outlined, color: navy),
                  SizedBox(width: 10),
                  LocalizedText(
                    'Edit Profile',
                    style: TextStyle(color: navy, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _editField(
                        controller: nameController,
                        label: 'Full Name',
                        icon: Icons.person_outline,
                      ),

                      const SizedBox(height: 15),

                      _editField(
                        controller: emailController,
                        label: 'Email Address',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return translateUiText('Email is required');
                          }

                          if (!value.contains('@') || !value.contains('.')) {
                            return translateUiText('Enter a valid email');
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 15),

                      _editField(
                        controller: phoneController,
                        label: 'Phone Number',
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),

                      const SizedBox(height: 15),

                      // Language dropdown
                      DropdownButtonFormField<String>(
                        initialValue: selectedLanguage,
                        decoration: InputDecoration(
                          labelText: translateUiText('Language'),
                          prefixIcon: const Icon(Icons.translate, color: navy),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'English (US)',
                            child: LocalizedText('English (US)'),
                          ),
                          DropdownMenuItem(
                            value: 'Arabic',
                            child: LocalizedText('Arabic'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedLanguage = value;
                            });
                          }
                        },
                      ),

                      const SizedBox(height: 15),

                      // Relationship dropdown
                      DropdownButtonFormField<String>(
                        initialValue: selectedRelationship,
                        decoration: InputDecoration(
                          labelText: translateUiText('Relationship'),
                          prefixIcon: const Icon(
                            Icons.people_outline,
                            color: navy,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Family Caregiver',
                            child: LocalizedText('Family Caregiver'),
                          ),
                          DropdownMenuItem(
                            value: 'Friend',
                            child: LocalizedText('Friend'),
                          ),
                          DropdownMenuItem(
                            value: 'Professional Caregiver',
                            child: LocalizedText('Professional Caregiver'),
                          ),
                          DropdownMenuItem(
                            value: 'Other',
                            child: LocalizedText('Other'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedRelationship = value;
                            });
                          }
                        },
                      ),

                      const SizedBox(height: 15),

                      // Read only caregiver ID
                      TextFormField(
                        initialValue: _caregiverId,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: translateUiText('Caregiver ID'),
                          prefixIcon: const Icon(
                            Icons.badge_outlined,
                            color: navy,
                          ),
                          filled: true,
                          fillColor: background,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const LocalizedText(
                    'Cancel',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    setState(() {
                      _name = nameController.text.trim();
                      _email = emailController.text.trim();
                      _phone = phoneController.text.trim();
                      _language = selectedLanguage;
                      AppLanguage.setLanguage(
                        selectedLanguage == 'Arabic' ? 'ar' : 'en',
                      );
                      _relationship = selectedRelationship;
                    });

                    Navigator.pop(dialogContext);

                    ScaffoldMessenger.of(this.context).showSnackBar(
                      const SnackBar(
                        content: LocalizedText('Profile updated successfully.'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const LocalizedText('Save Changes'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Logout confirmation
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const LocalizedText('Log Out'),
          content: const LocalizedText('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const LocalizedText('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.go('/login');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const LocalizedText('Log Out'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  ClipOval(
                    child: Image.asset(
                      'assets/logos/caregiverLogo.png',
                      width: 35,
                      height: 35,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 10),

                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LocalizedText(
                        'CAREGIVER',
                        style: TextStyle(fontSize: 9, color: Colors.black54),
                      ),

                      LocalizedText(
                        'Profile',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // Caregiver profile card
              _caregiverCard(),

              const SizedBox(height: 12),

              // Linked user card
              _linkedUserCard(),

              const SizedBox(height: 12),

              // Logout
              _logoutButton(),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _bottomNavigation(),
    );
  }

  // Caregiver information card
  Widget _caregiverCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 23,
                backgroundColor: Color(0xFFE2E8EF),
                child: Icon(Icons.person, color: navy, size: 28),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LocalizedText(
                      _name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),

                    const LocalizedText(
                      'CAREGIVER ID:',
                      style: TextStyle(fontSize: 8, color: Colors.black54),
                    ),

                    LocalizedText(
                      _caregiverId,
                      style: const TextStyle(fontSize: 9),
                    ),

                    const SizedBox(height: 3),

                    LocalizedText(
                      '♧ $_relationship',
                      style: const TextStyle(fontSize: 9, color: navy),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Profile details
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                _InfoRow(Icons.email_outlined, 'Email', _email),

                _InfoRow(Icons.phone_outlined, 'Phone', _phone),

                _InfoRow(Icons.translate, 'Language', _language),

                _InfoRow(Icons.people_outline, 'Relationship', _relationship),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Edit profile
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _showEditProfileDialog,
              icon: const Icon(Icons.edit, size: 14),
              label: const LocalizedText(
                'Edit Profile',
                style: TextStyle(fontSize: 11),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE5E7EB),
                foregroundColor: navy,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Linked user card
  Widget _linkedUserCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.link, color: navy, size: 16),

              const SizedBox(width: 5),

              const Expanded(
                child: LocalizedText(
                  'Linked User',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE4FFF3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const LocalizedText(
                  '● Connected',
                  style: TextStyle(color: Color(0xFF00865A), fontSize: 9),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Color(0xFFDCE5E8),
                  child: Icon(Icons.person, color: navy),
                ),

                SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LocalizedText(
                        'Sarah Hesham',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),

                      SizedBox(height: 4),

                      LocalizedText(
                        'Primary Ward • Active Sensor',
                        style: TextStyle(fontSize: 9),
                      ),

                      LocalizedText('Active', style: TextStyle(fontSize: 9)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // View requests / linked users
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.go('/caregiver/linked-users');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD5E4FF),
                foregroundColor: navy,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              child: const Row(
                children: [
                  Icon(Icons.people_outline, size: 14),

                  SizedBox(width: 7),

                  LocalizedText(
                    'View Requests',
                    style: TextStyle(fontSize: 10),
                  ),

                  Spacer(),

                  LocalizedText(
                    '0 Pending',
                    style: TextStyle(fontSize: 9, color: navy),
                  ),

                  Icon(Icons.chevron_right, size: 15),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Logout button
  Widget _logoutButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ElevatedButton.icon(
        onPressed: _showLogoutDialog,
        icon: const Icon(Icons.logout, size: 14),
        label: const LocalizedText('Log Out', style: TextStyle(fontSize: 11)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFFD9D6),
          foregroundColor: Colors.red,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        ),
      ),
    );
  }

  // Bottom navigation
  Widget _bottomNavigation() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 3,
      selectedItemColor: navy,
      unselectedItemColor: Colors.black54,
      selectedFontSize: 9,
      unselectedFontSize: 9,

      onTap: (index) {
        switch (index) {
          case 0:
            context.go('/caregiver/home');
            break;

          case 1:
            context.go('/caregiver/location');
            break;

          case 2:
            context.go('/caregiver/alerts');
            break;

          case 3:
            context.go('/caregiver/profile');
            break;
        }
      },

      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: translateUiText('Home'),
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.location_on_outlined),
          label: translateUiText('Location'),
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.notifications_none),
          label: translateUiText('Alerts'),
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: translateUiText('Profile'),
        ),
      ],
    );
  }

  // Editable field
  Widget _editField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: translateUiText(label),
        prefixIcon: Icon(icon, color: navy),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: navy, width: 1.5),
        ),
      ),
    );
  }
}

// Information row
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoRow(this.icon, this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icon, size: 13, color: Colors.black54),

          const SizedBox(width: 8),

          Expanded(
            child: LocalizedText(title, style: const TextStyle(fontSize: 9)),
          ),

          Flexible(
            child: LocalizedText(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
