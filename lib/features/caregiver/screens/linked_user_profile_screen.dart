import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import '../../../core/constants/app_colors.dart';
import 'package:go_router/go_router.dart';

class LinkedUserProfileScreen extends StatelessWidget {
  const LinkedUserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => context.go('/caregiver/home'),
        ),
        title: const LocalizedText(
          'USER PROFILE',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 55,
              backgroundColor: AppColors.lightBlue,
              child: Icon(Icons.person, size: 60, color: AppColors.primary),
            ),

            const SizedBox(height: 16),

            const LocalizedText(
              'Sarah Hesham',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),

            const SizedBox(height: 8),

            const LocalizedText(
              'Linked Member',
              style: TextStyle(color: AppColors.textGray, fontSize: 14),
            ),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFE1F6E8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const LocalizedText(
                'Connected',
                style: TextStyle(
                  color: Color(0xFF16803D),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 30),

            _buildInfoCard(
              icon: Icons.badge_outlined,
              title: 'Member ID',
              value: '10482',
            ),

            const SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.person_outline,
              title: 'Full Name',
              value: 'Sarah Hesham',
            ),

            const SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.link,
              title: 'Relationship',
              value: 'Primary Ward',
            ),

            const SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.location_on_outlined,
              title: 'Location Sharing',
              value: 'Enabled',
            ),

            const SizedBox(height: 12),

            _buildInfoCard(
              icon: Icons.shield_outlined,
              title: 'Active Safe Zones',
              value: '2 Safe Zones',
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.go('/caregiver/home');
                },
                icon: const Icon(Icons.arrow_back),
                label: const LocalizedText('Back to Home'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDF0F4)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText(
                  title,
                  style: const TextStyle(
                    color: AppColors.textGray,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 5),

                LocalizedText(
                  value,
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
