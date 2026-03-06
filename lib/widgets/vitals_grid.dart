import 'package:flutter/material.dart';
import 'heart_rate_card.dart';
import 'spo2_card.dart';
import 'bp_trend_card.dart';
import 'temp_card.dart';

class VitalsGrid extends StatelessWidget {
  const VitalsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 0.85,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      children: const [
        HeartRateCard(),
        SpO2Card(),
        BpTrendCard(),
        TempCard(),
      ],
    );
  }
}
