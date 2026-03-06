import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class AlertCard extends StatelessWidget {
  final String title;
  final String value;
  final Color valueColor;
  final IconData icon;
  final Color iconColor;

  const AlertCard({
    super.key,
    required this.title,
    required this.value,
    required this.valueColor,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    Widget valueText = Text(
      value,
      style: TextStyle(fontFamily: 'Lufga', fontSize: 14, fontWeight: FontWeight.bold, color: valueColor),
    );

    return Container(
      decoration: BoxDecoration(
        color: valueColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: valueColor.withValues(alpha: 0.3)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(title, style: const TextStyle(fontFamily: 'Lufga', fontSize: 10, color: kTextSecondary)),
              const Spacer(),
              Icon(icon, color: iconColor, size: 16),
            ],
          ),
          const SizedBox(height: 4),
          valueText,
        ],
      ),
    );
  }
}

