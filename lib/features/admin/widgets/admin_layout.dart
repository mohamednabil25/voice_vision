import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/main-widgets/language_switcher.dart';

import 'admin_sidebar.dart';

class AdminLayout extends StatelessWidget {
  final String selectedItem;
  final String title;
  final Widget child;

  const AdminLayout({
    super.key,
    required this.selectedItem,
    required this.title,
    required this.child,
  });

  static const Color background = Color(0xFFF5F7FA);
  static const Color navy = Color(0xFF0B2945);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Check screen size
        final isDesktop = constraints.maxWidth > 750;

        return Scaffold(
          backgroundColor: background,

          // Show Drawer only on small screens
          drawer: isDesktop
              ? null
              : Drawer(
                  width: 250,
                  child: SafeArea(
                    child: AdminSidebar(selectedItem: selectedItem),
                  ),
                ),

          body: SafeArea(
            child: Row(
              children: [
                // Permanent sidebar on desktop only
                if (isDesktop) AdminSidebar(selectedItem: selectedItem),

                // Page content
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(isDesktop ? 22 : 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              // Menu button on small screens
                              if (!isDesktop)
                                Builder(
                                  builder: (context) {
                                    return IconButton(
                                      icon: const Icon(Icons.menu, color: navy),
                                      onPressed: () {
                                        Scaffold.of(context).openDrawer();
                                      },
                                    );
                                  },
                                ),

                              // Page title
                              Expanded(
                                child: LocalizedText(
                                  title,
                                  style: TextStyle(
                                    fontSize: isDesktop ? 22 : 18,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF202830),
                                  ),
                                ),
                              ),

                              const LanguageSwitcher(),

                              // Admin icon
                              const CircleAvatar(
                                backgroundColor: navy,
                                radius: 20,
                                child: Icon(
                                  Icons.admin_panel_settings,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Current page
                        Expanded(child: child),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
