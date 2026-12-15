import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/colors.dart';

class EmergencyPage extends StatelessWidget {
  const EmergencyPage({super.key});

  static const Color _alertColor = AppColors.red;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colorss.gray,
      appBar: AppBar(
        backgroundColor: Colorss.primaryColor,
        foregroundColor: Colorss.blue2,
        titleSpacing: 0,
        title: const LocalizedText(
          'Emergency&Safety',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 112),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SafetyAlertCard(alertColor: _alertColor),
              const SizedBox(height: 16),
              _InformationCard(
                icon: Icons.location_on,
                title: 'Safe Zone Active',
                trailing: IconButton(
                  onPressed: () {},
                  tooltip: translateUiText('Play safe zone details'),
                  icon: const Icon(Icons.volume_up_outlined, size: 22),
                ),
                children: [
                  _StatusTag(label: 'VERIFIED'),
                  SizedBox(height: 3),
                  LocalizedText(
                    'Home • Downtown District',
                    style: TextStyle(
                      color: Colorss.blue2,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2),
                  LocalizedText(
                    'Perimeter standard: 300m radius',
                    style: TextStyle(color: Colorss.blue2, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _InformationCard(
                icon: Icons.my_location,
                title: 'GPS',
                trailing: IconButton(
                  onPressed: () {},
                  tooltip: translateUiText('Share location'),
                  icon: const Icon(Icons.share_location_outlined, size: 22),
                ),
                children: [
                  LocalizedText(
                    '37.7749° N, 122.4194° W',
                    style: TextStyle(color: Colorss.blue2, fontSize: 13),
                  ),
                  LocalizedText(
                    '• Streaming',
                    style: TextStyle(color: Colorss.blue2, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _InformationCard(
                icon: Icons.shield_outlined,
                title: 'Caregiver',
                tag: 'PRIMARY',
                trailing: CircleAvatar(
                  radius: 19,
                  backgroundColor: Colorss.blue2,
                  child: IconButton(
                    onPressed: () {},
                    tooltip: translateUiText('Call caregiver'),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints.tightFor(
                      width: 38,
                      height: 38,
                    ),
                    splashRadius: 19,
                    icon: const Icon(Icons.call, color: Colors.white, size: 19),
                  ),
                ),
                children: [
                  LocalizedText(
                    'Sarah Mohamed',
                    style: TextStyle(
                      color: Colorss.blue2,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 3),
                  LocalizedText(
                    '• +20 11 45896234\n• Direct Channel Ready',
                    style: TextStyle(
                      color: Colorss.blue2,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const Padding(
                padding: EdgeInsetsDirectional.only(start: 2, bottom: 10),
                child: LocalizedText(
                  'Rapid Sensory Actions',
                  style: TextStyle(
                    color: Colorss.blue2,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              _RapidActionButton(
                label: 'Call Caregiver Directly',
                icon: Icons.phone_in_talk_outlined,
                backgroundColor: Colorss.blue2,
                foregroundColor: Colorss.primaryColor,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              _RapidActionButton(
                label: 'Send Location',
                icon: Icons.cell_tower,
                backgroundColor: Colorss.blue3,
                foregroundColor: Colorss.blue2,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SizedBox(
        width: width * 0.18,
        height: height * 0.08,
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

class _SafetyAlertCard extends StatelessWidget {
  final Color alertColor;

  const _SafetyAlertCard({required this.alertColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colorss.primaryColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12041B3C),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.crisis_alert, color: alertColor, size: 19),
              const SizedBox(width: 7),
              Expanded(
                child: LocalizedText(
                  'SAFETY ALERT',
                  style: TextStyle(
                    color: alertColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colorss.redBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const LocalizedText(
                  'HOLD 3s',
                  style: TextStyle(
                    color: Colorss.blue2,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: alertColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
              child: const LocalizedText(
                'SAFETY ALERT',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colorss.gray,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.vibration, color: Colorss.blue1, size: 19),
                SizedBox(width: 10),
                Flexible(
                  child: LocalizedText(
                    'Vibrates every second while holding',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colorss.blue2,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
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

class _InformationCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? tag;
  final Widget trailing;
  final List<Widget> children;

  const _InformationCard({
    required this.icon,
    required this.title,
    required this.trailing,
    required this.children,
    this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colorss.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _IconBubble(icon: icon, size: 44, tooltip: title),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: LocalizedText(
                        title,
                        style: const TextStyle(
                          color: Colorss.blue2,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (tag != null) ...[
                      const SizedBox(width: 7),
                      _StatusTag(label: tag!),
                    ],
                  ],
                ),
                const SizedBox(height: 5),
                ...children,
              ],
            ),
          ),
          const SizedBox(width: 8),
          trailing,
        ],
      ),
    );
  }
}

class _IconBubble extends StatelessWidget {
  final IconData icon;
  final double size;
  final String tooltip;

  const _IconBubble({
    required this.icon,
    required this.tooltip,
    this.size = 38,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Material(
        color: Colorss.blue3,
        shape: const CircleBorder(),
        child: IconButton(
          onPressed: () {},
          tooltip: tooltip,
          padding: EdgeInsets.zero,
          constraints: BoxConstraints.tightFor(width: size, height: size),
          splashRadius: size / 2,
          icon: Icon(icon, color: Colorss.blue2, size: 23),
        ),
      ),
    );
  }
}

class _StatusTag extends StatelessWidget {
  final String label;

  const _StatusTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: Colorss.blue3,
        borderRadius: BorderRadius.circular(5),
      ),
      child: LocalizedText(
        label,
        style: const TextStyle(
          color: Colorss.blue2,
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _RapidActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onPressed;

  const _RapidActionButton({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 21),
            const SizedBox(width: 11),
            Expanded(
              child: LocalizedText(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? Icons.chevron_left
                  : Icons.chevron_right,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}
