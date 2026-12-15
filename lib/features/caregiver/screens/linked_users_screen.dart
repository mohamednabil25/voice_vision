import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:go_router/go_router.dart';

class LinkedUsersScreen extends StatefulWidget {
  const LinkedUsersScreen({super.key});

  @override
  State<LinkedUsersScreen> createState() => _LinkedUsersScreenState();
}

class _LinkedUsersScreenState extends State<LinkedUsersScreen> {
  static const Color navy = Color(0xFF003459);
  static const Color lightBlue = Color(0xFFEAF4FA);
  static const Color background = Color(0xFFF5F7FA);
  static const Color textColor = Color(0xFF263238);
  static const Color muted = Color(0xFF718096);

  // Pending connection requests
  final List<Map<String, dynamic>> _pendingRequests = [
    {
      'name': 'Sarah Hesham',
      'initials': 'SH',
      'language': 'English (US)',
      'role': 'Primary Caregiver',
      'date': 'Received 2 hours ago',
      'message':
          'Sarah has requested you as her primary safety caregiver. '
          'Approving allows shared route tracking and instant voice check-ins.',
    },
  ];

  // Connected users
  final List<Map<String, dynamic>> _linkedUsers = [
    {
      'name': 'Ali Hassan',
      'initials': 'AH',
      'connectedDate': 'Oct 24, 2026',
      'status': 'Active Ward',
    },
  ];

  // Accept request
  void _acceptRequest(int index) {
    final request = _pendingRequests[index];

    setState(() {
      _linkedUsers.add({
        'name': request['name'],
        'initials': request['initials'],
        'connectedDate': 'Connected today',
        'status': 'Active Ward',
      });

      _pendingRequests.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: LocalizedText('Connection request accepted.')),
    );
  }

  // Decline request
  void _declineRequest(int index) {
    final name = _pendingRequests[index]['name'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const LocalizedText('Decline Request'),
          content: LocalizedText(
            'Are you sure you want to decline the request from $name?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const LocalizedText('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _pendingRequests.removeAt(index);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: LocalizedText('Request declined.')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const LocalizedText('Decline'),
            ),
          ],
        );
      },
    );
  }

  // Remove a connected user
  void _removeUser(int index) {
    final name = _linkedUsers[index]['name'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const LocalizedText('Disconnect User'),
          content: LocalizedText('Are you sure you want to disconnect $name?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const LocalizedText('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _linkedUsers.removeAt(index);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: LocalizedText('User disconnected successfully.'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const LocalizedText('Disconnect'),
            ),
          ],
        );
      },
    );
  }

  // Locate user
  void _locateUser(String name) {
    context.go('/caregiver/location');
  }

  // Voice call UI action
  void _voiceCall(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: LocalizedText('Voice call with $name is not available yet.'),
      ),
    );
  }

  // More settings
  void _userSettings(String name) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: LocalizedText('$name Settings'),
          content: const LocalizedText(
            'Manage the connection with this linked user.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const LocalizedText('Close'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                final index = _linkedUsers.indexWhere(
                  (user) => user['name'] == name,
                );

                if (index != -1) {
                  _removeUser(index);
                }
              },
              child: const LocalizedText(
                'Disconnect',
                style: TextStyle(color: Colors.red),
              ),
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

      // App bar
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        foregroundColor: textColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go('/caregiver/profile');
          },
        ),
        title: const LocalizedText(
          'Links Settings',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Connection Requests Header
              _connectionHeader(),

              const SizedBox(height: 15),

              // Pending request count
              _pendingStatus(),

              const SizedBox(height: 12),

              // Pending requests
              if (_pendingRequests.isEmpty)
                _emptyRequests()
              else
                ...List.generate(
                  _pendingRequests.length,
                  (index) => _pendingRequestCard(index),
                ),

              const SizedBox(height: 25),

              // Active care wards
              _activeWardsHeader(),

              const SizedBox(height: 12),

              if (_linkedUsers.isEmpty)
                _emptyLinkedUsers()
              else
                ...List.generate(
                  _linkedUsers.length,
                  (index) => _activeWardCard(index),
                ),

              const SizedBox(height: 25),

              // Queue status
              _queueCard(),

              const SizedBox(height: 15),

              // Privacy information
              _privacyCard(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Connection Requests header card
  Widget _connectionHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.link, color: Colors.white, size: 24),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText(
                  'Connection Requests',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 6),

                LocalizedText(
                  'Review and manage direct care invitations initiated '
                  'by blind users. Mutual consent activates safe telemetry '
                  'and voice alerts.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Pending request count
  Widget _pendingStatus() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5EAF0)),
      ),
      child: Row(
        children: [
          const Icon(Icons.notifications_none, size: 16, color: navy),

          const SizedBox(width: 8),

          Expanded(
            child: LocalizedText(
              '${_pendingRequests.length} Pending Care Request'
              '${_pendingRequests.length == 1 ? '' : 's'}',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE5EEFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const LocalizedText(
              'Awaiting You',
              style: TextStyle(color: Color(0xFF476B9B), fontSize: 9),
            ),
          ),
        ],
      ),
    );
  }

  // Pending request card
  Widget _pendingRequestCard(int index) {
    final request = _pendingRequests[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE5EAF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User details
          Row(
            children: [
              _avatar(request['initials'], radius: 23),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: LocalizedText(
                            request['name'],
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                        ),

                        const SizedBox(width: 4),

                        const Icon(Icons.verified, color: navy, size: 13),
                      ],
                    ),

                    const SizedBox(height: 3),

                    LocalizedText(
                      request['date'],
                      style: const TextStyle(fontSize: 9, color: muted),
                    ),
                  ],
                ),
              ),

              _statusBadge('Pending', const Color(0xFFD5E5FF)),
            ],
          ),

          const SizedBox(height: 12),

          // Request information
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Column(
              children: [
                _requestInfo(Icons.translate, 'Language', request['language']),

                const SizedBox(height: 8),

                _requestInfo(
                  Icons.people_outline,
                  'Role Requested',
                  request['role'],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Request message
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8FB),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.format_quote, size: 15, color: navy),

                const SizedBox(width: 5),

                Expanded(
                  child: LocalizedText(
                    request['message'],
                    style: const TextStyle(
                      fontSize: 10,
                      color: muted,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Accept / Decline
          Row(
            children: [
              Expanded(
                child: _actionButton(
                  label: 'Decline',
                  icon: Icons.close,
                  backgroundColor: const Color(0xFFE5E7EB),
                  foregroundColor: Colors.red,
                  onPressed: () => _declineRequest(index),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: _actionButton(
                  label: 'Accept Link',
                  icon: Icons.check,
                  backgroundColor: navy,
                  foregroundColor: Colors.white,
                  onPressed: () => _acceptRequest(index),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Active care wards header
  Widget _activeWardsHeader() {
    return Row(
      children: [
        const Icon(Icons.shield_outlined, size: 17, color: navy),

        const SizedBox(width: 7),

        const Expanded(
          child: LocalizedText(
            'Active Care Wards',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ),

        LocalizedText(
          '${_linkedUsers.length} Connected',
          style: const TextStyle(fontSize: 10, color: muted),
        ),
      ],
    );
  }

  // Active ward card
  Widget _activeWardCard(int index) {
    final user = _linkedUsers[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE5EAF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User profile
          Row(
            children: [
              _avatar(user['initials'], radius: 23),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LocalizedText(
                      user['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 4),

                    LocalizedText(
                      'Connected on ${user['connectedDate']}',
                      style: const TextStyle(fontSize: 9, color: muted),
                    ),
                  ],
                ),
              ),

              _statusBadge('Active Ward', const Color(0xFFD5E5FF)),
            ],
          ),

          const SizedBox(height: 12),

          // Active channels
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Row(
              children: [
                Icon(Icons.sensors, size: 14, color: navy),

                SizedBox(width: 7),

                Expanded(
                  child: LocalizedText(
                    'Location & SOS channels active',
                    style: TextStyle(fontSize: 10, color: muted),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Actions
          Row(
            children: [
              Expanded(
                child: _smallActionButton(
                  icon: Icons.location_on_outlined,
                  label: 'Locate',
                  onPressed: () => _locateUser(user['name']),
                ),
              ),

              const SizedBox(width: 7),

              Expanded(
                child: _smallActionButton(
                  icon: Icons.phone_outlined,
                  label: 'Voice Call',
                  onPressed: () => _voiceCall(user['name']),
                ),
              ),

              const SizedBox(width: 7),

              SizedBox(
                width: 42,
                height: 40,
                child: OutlinedButton(
                  onPressed: () => _userSettings(user['name']),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    side: const BorderSide(color: Color(0xFFE5EAF0)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: const Icon(Icons.tune, color: navy, size: 17),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Empty pending requests
  Widget _emptyRequests() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Column(
        children: [
          Icon(Icons.check_circle_outline, size: 30, color: navy),
          SizedBox(height: 8),
          LocalizedText(
            'No pending connection requests.',
            style: TextStyle(fontSize: 12, color: muted),
          ),
        ],
      ),
    );
  }

  // Empty linked users
  Widget _emptyLinkedUsers() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Column(
        children: [
          Icon(Icons.people_outline, size: 35, color: muted),
          SizedBox(height: 8),
          LocalizedText(
            'No active care wards.',
            style: TextStyle(fontSize: 12, color: muted),
          ),
        ],
      ),
    );
  }

  // Queue card
  Widget _queueCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: background,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_outline,
              color: navy,
              size: 28,
            ),
          ),

          const SizedBox(height: 12),

          const LocalizedText(
            'Queue Up to Date',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),

          const SizedBox(height: 6),

          const LocalizedText(
            'No additional pending connection requests. '
            'When a visually impaired user designates you in their app, '
            'their profile card appears here immediately.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, fontSize: 10, height: 1.5),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock_outline, size: 12, color: muted),

                SizedBox(width: 6),

                Flexible(
                  child: LocalizedText(
                    'Direct cryptographic trust. Zero QR or link codes needed.',
                    style: TextStyle(fontSize: 9, color: muted),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Privacy card
  Widget _privacyCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.shield_outlined, color: navy, size: 16),

          const SizedBox(width: 8),

          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: translateUiText('Your Caregiver Privacy: '),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  TextSpan(
                    text: translateUiText(
                      'Blind users can only send connection requests '
                      'using your registered phone or caregiver handle.',
                    ),
                    style: TextStyle(color: muted),
                  ),
                ],
              ),
              style: TextStyle(fontSize: 10, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  // Request information row
  Widget _requestInfo(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 13, color: muted),

        const SizedBox(width: 7),

        Expanded(
          child: LocalizedText(
            label,
            style: const TextStyle(fontSize: 10, color: muted),
          ),
        ),

        Flexible(
          child: LocalizedText(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontSize: 10,
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // Avatar
  Widget _avatar(String initials, {double radius = 23}) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: lightBlue,
      child: LocalizedText(
        initials,
        style: const TextStyle(
          color: navy,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  // Status badge
  Widget _statusBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: LocalizedText(
        label,
        style: const TextStyle(
          color: navy,
          fontSize: 9,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Main action button
  Widget _actionButton({
    required String label,
    required IconData icon,
    required Color backgroundColor,
    required Color foregroundColor,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 40,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 14),
        label: LocalizedText(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  // Small action button
  Widget _smallActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 40,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 14),
        label: LocalizedText(label, style: const TextStyle(fontSize: 10)),
        style: OutlinedButton.styleFrom(
          foregroundColor: navy,
          backgroundColor: background,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          side: BorderSide.none,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
        ),
      ),
    );
  }
}
