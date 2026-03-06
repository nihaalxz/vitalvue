import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'alert_card.dart';

class ClinicalAlertsSection extends StatelessWidget {
  const ClinicalAlertsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Clinical Alerts',
          style: TextStyle(fontFamily: 'Lufga', fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 2.8,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          children: const [
            AlertCard(
              title: "NEWS2",
              value: "Score 8",
              valueColor: kCriticalRed,
              icon: Icons.show_chart,
              iconColor: kCriticalRed,
            ),
            AlertCard(
              title: "AF Warning",
              value: "Normal",
              valueColor: kSuccessGreen,
              icon: Icons.bolt,
              iconColor: kSuccessGreen,
            ),
            AlertCard(
              title: "Stroke Risk",
              value: "High",
              valueColor: kCriticalRed,
              icon: Icons.psychology_outlined,
              iconColor: kCriticalRed,
            ),
            AlertCard(
              title: "Seizure Risk",
              value: "High",
              valueColor: kCriticalRed,
              icon: Icons.sentiment_dissatisfied_outlined,
              iconColor: kCriticalRed,
            ),
          ],
        ),
      ],
    );
  }
}
