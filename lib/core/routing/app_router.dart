import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:voice_vision/Homescrren/homescreen.dart';

import 'package:voice_vision/features/authentication/screens/login_screen.dart';
import 'package:voice_vision/features/authentication/screens/forgot_password_screen.dart';
import 'package:voice_vision/features/authentication/screens/register_screen.dart';
import 'package:voice_vision/features/authentication/screens/splash_screen.dart';

import 'package:voice_vision/features/caregiver/screens/caregiver_home_screen.dart';
import 'package:voice_vision/features/caregiver/screens/safe_zone_screen.dart';
import 'package:voice_vision/features/caregiver/screens/location_screen.dart';
import 'package:voice_vision/features/caregiver/screens/linked_users_screen.dart';
import 'package:voice_vision/features/caregiver/screens/linked_user_profile_screen.dart';
import 'package:voice_vision/features/caregiver/screens/alerts_screen.dart';
import 'package:voice_vision/features/caregiver/screens/profile_screen.dart';

import 'package:voice_vision/features/admin/screens/admin_dashboard_screen.dart';
import 'package:voice_vision/features/admin/screens/admin_section_screen.dart';
import 'package:voice_vision/features/admin/screens/admin_profile_screen.dart';
import 'package:voice_vision/features/settings/screens/settings_screen.dart';

import 'package:voice_vision/core/theme/app_theme.dart';

class AppRouter {
  static Widget _caregiverPage(Widget child) {
    return Theme(data: AppTheme.lightTheme, child: child);
  }

  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/', redirect: (context, state) => '/login'),

      GoRoute(
        path: '/user/home',
        builder: (context, state) => const HomeScreen(),
      ),

      GoRoute(
        path: '/user/settings',
        builder: (context, state) => const SettingsScreen(),
      ),

      GoRoute(
        path: '/splash',
        builder: (context, state) => _caregiverPage(const SplashScreen()),
      ),

      GoRoute(
        path: '/login',
        builder: (context, state) => _caregiverPage(const LoginScreen()),
      ),

      GoRoute(
        path: '/forgot-password',
        builder: (context, state) =>
            _caregiverPage(const ForgotPasswordScreen()),
      ),

      GoRoute(
        path: '/register',
        builder: (context, state) => _caregiverPage(const RegisterScreen()),
      ),

      GoRoute(
        path: '/caregiver/home',
        builder: (context, state) =>
            _caregiverPage(const CaregiverHomeScreen()),
      ),

      GoRoute(
        path: '/caregiver/safe-zones',
        builder: (context, state) => _caregiverPage(const SafeZoneScreen()),
      ),

      GoRoute(
        path: '/caregiver/location',
        builder: (context, state) => _caregiverPage(const LocationScreen()),
      ),

      GoRoute(
        path: '/caregiver/linked-users',
        builder: (context, state) => _caregiverPage(const LinkedUsersScreen()),
      ),

      GoRoute(
        path: '/caregiver/linked-user-profile',
        builder: (context, state) =>
            _caregiverPage(const LinkedUserProfileScreen()),
      ),

      GoRoute(
        path: '/caregiver/alerts',
        builder: (context, state) => _caregiverPage(const AlertsScreen()),
      ),

      GoRoute(
        path: '/caregiver/profile',
        builder: (context, state) => _caregiverPage(const ProfileScreen()),
      ),

      GoRoute(
        path: '/admin/admin-dashboard',
        builder: (context, state) =>
            _caregiverPage(const AdminDashboardScreen()),
      ),

      GoRoute(
        path: '/admin/users',
        builder: (context, state) => _caregiverPage(
          const AdminSectionScreen(
            title: 'Users',
            selectedItem: 'Users',
            columns: ['User ID', 'Name', 'Email', 'Status'],
            rows: [
              ['USR-001', 'Sarah Hesham', 'sarah@example.com', 'Active'],
              ['USR-002', 'Ali Hassan', 'ali@example.com', 'Active'],
            ],
          ),
        ),
      ),

      GoRoute(
        path: '/admin/caregivers',
        builder: (context, state) => _caregiverPage(
          const AdminSectionScreen(
            title: 'Caregivers',
            selectedItem: 'Caregivers',
            columns: ['ID', 'Name', 'Email', 'Linked Users'],
            rows: [
              ['CG-001', 'Khaled Ahmed', 'khaled@example.com', '2'],
              ['CG-002', 'Ahmed Ali', 'ahmed@example.com', '1'],
            ],
          ),
        ),
      ),

      GoRoute(
        path: '/admin/safety-alerts',
        builder: (context, state) => _caregiverPage(
          const AdminSectionScreen(
            title: 'Safety Alerts',
            selectedItem: 'Safety Alerts',
            columns: ['Alert ID', 'Type', 'Severity', 'Created At'],
            rows: [
              ['ALT-1092', 'Safe Zone Exit', 'High', 'Oct 30'],
              ['ALT-1091', 'Fire', 'Medium', 'Oct 30'],
              ['ALT-1090', 'Device Reconnected', 'Low', 'Oct 29'],
            ],
          ),
        ),
      ),

      GoRoute(
        path: '/admin/sos-requests',
        builder: (context, state) => _caregiverPage(
          const AdminSectionScreen(
            title: 'SOS Requests',
            selectedItem: 'SOS Requests',
            columns: ['SOS ID', 'Message', 'Status'],
            rows: [
              ['SOS-402', 'Emergency assistance', 'Delivered'],
              ['SOS-401', 'Voice distress beacon', 'Acknowledged'],
            ],
          ),
        ),
      ),

      GoRoute(
        path: '/admin/logs',
        builder: (context, state) => _caregiverPage(
          const AdminSectionScreen(
            title: 'Logs',
            selectedItem: 'Logs',
            columns: ['Log ID', 'Action', 'Details', 'Created At'],
            rows: [
              ['LOG-8841', 'Caregiver Link', 'Link confirmed', 'Oct 30'],
              ['LOG-8840', 'Geofence Check', 'Boundary evaluation', 'Oct 30'],
              ['LOG-8839', 'Authentication', 'Admin login', 'Oct 30'],
            ],
          ),
        ),
      ),

      GoRoute(
        path: '/admin/profile',
        builder: (context, state) => _caregiverPage(const AdminProfileScreen()),
      ),
    ],
  );
}
