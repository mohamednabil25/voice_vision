import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import '../widgets/admin_layout.dart';

class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() => _AdminProfileScreenState();
}

class _AdminProfileScreenState extends State<AdminProfileScreen> {
  static const Color navy = Color(0xFF0B2945);
  static const Color background = Color(0xFFF5F7FA);

  String _name = 'System Administrator';
  String _email = 'admin@voicevision.com';
  String _phone = '011 5687 6945';

  final String _adminId = 'ADM-9402';
  final String _role = 'System Administrator';
  final String _status = 'Active';
  final String _accessLevel = 'Full Access';

  // Open edit profile dialog
  void _showEditProfileDialog() {
    final nameController = TextEditingController(text: _name);
    final emailController = TextEditingController(text: _email);
    final phoneController = TextEditingController(text: _phone);

    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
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

                  // Admin ID - read only
                  _readOnlyField(label: 'Admin ID', value: _adminId),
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
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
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
  }

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      selectedItem: 'Profile',
      title: 'Administrator Profile',

      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile icon
              const CircleAvatar(
                radius: 40,
                backgroundColor: navy,
                child: Icon(
                  Icons.admin_panel_settings,
                  color: Colors.white,
                  size: 40,
                ),
              ),

              const SizedBox(height: 20),

              // Name
              LocalizedText(
                _name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),

              const SizedBox(height: 8),

              LocalizedText(
                'Admin ID: $_adminId',
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),

              const SizedBox(height: 25),

              // Profile information
              _profileField('Email Address', _email, Icons.email_outlined),

              _profileField('Phone Number', _phone, Icons.phone_outlined),

              _profileField('Role', _role, Icons.admin_panel_settings_outlined),

              _profileField(
                'Account Status',
                _status,
                Icons.check_circle_outline,
              ),

              _profileField(
                'Access Level',
                _accessLevel,
                Icons.security_outlined,
              ),

              const SizedBox(height: 20),

              // Edit button
              SizedBox(
                width: 200,
                child: ElevatedButton.icon(
                  onPressed: _showEditProfileDialog,
                  icon: const Icon(Icons.edit_outlined),
                  label: const LocalizedText('Edit Profile'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Profile information field
  Widget _profileField(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: navy, size: 16),

              const SizedBox(width: 8),

              LocalizedText(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),

          const SizedBox(height: 8),

          LocalizedText(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
              color: Color(0xFF263238),
            ),
          ),

          const SizedBox(height: 10),

          const Divider(),
        ],
      ),
    );
  }

  // Editable form field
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

  // Read-only form field
  Widget _readOnlyField({required String label, required String value}) {
    return TextFormField(
      initialValue: value,
      readOnly: true,
      decoration: InputDecoration(
        labelText: translateUiText(label),
        prefixIcon: const Icon(Icons.badge_outlined, color: navy),
        filled: true,
        fillColor: background,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
