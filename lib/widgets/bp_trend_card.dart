import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_theme.dart';
import '../data/dummy_data.dart';

class BpTrendCard extends StatefulWidget {
  const BpTrendCard({super.key});

  @override
  State<BpTrendCard> createState() => _BpTrendCardState();
}

class _BpTrendCardState extends State<BpTrendCard> {
  late Timer _timer;
  final Random _random = Random();
  List<double> _sysOffsets = [];
  List<double> _diaOffsets = [];

  @override
  void initState() {
    super.initState();
    _sysOffsets = List.filled(DummyData.bpSystolic.length, 0.0);
    _diaOffsets = List.filled(DummyData.bpDiastolic.length, 0.0);

    _timer = Timer.periodic(const Duration(milliseconds: 600), (timer) {
      if (!mounted) return;
      setState(() {
        for (int i = 0; i < _sysOffsets.length; i++) {
          _sysOffsets[i] = _random.nextDouble() * 80 - 40; // ±40 noise for high variance
          _diaOffsets[i] = _random.nextDouble() * 60 - 30; // ±30 noise
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140, // Ensure consistent height
      decoration: BoxDecoration(
        color: kCardBg,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    stops: [0.0, 0.4952, 1.0],
                    colors: [Color(0xFFFF80B5), Color(0xFFFF4D97), Color(0xFFFF80B5)],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'lib/assets/icons/ic_bp_trend.svg',
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text('BP Trend', style: TextStyle(fontFamily: 'Lufga', fontSize: 13, fontWeight: FontWeight.w500, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: const [
              Text('178/', style: TextStyle(fontFamily: 'Lufga', fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
              Text('133', style: TextStyle(fontFamily: 'Lufga', fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(width: 4),
              Text('mmHg', style: TextStyle(fontFamily: 'Lufga', fontSize: 11, color: kTextSecondary)),
            ],
          ),
          const Spacer(),
          SizedBox(
            height: 55, // Exact chart height demanded by prompt
            child: BarChart(
              BarChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                barTouchData: BarTouchData(enabled: false),
                minY: 0,
                barGroups: List.generate(DummyData.bpSystolic.length, (index) {
                  return BarChartGroupData(
                    x: index,
                    barsSpace: 1, // Bar spacing: 1
                    barRods: [
                      BarChartRodData(
                        toY: DummyData.bpSystolic[index] + _sysOffsets[index],
                        color: kAccentGold,
                        width: 4, // Bar width: 4
                        borderRadius: BorderRadius.zero,
                      ),
                      BarChartRodData(
                        toY: DummyData.bpDiastolic[index] + _diaOffsets[index],
                        color: kAccentGold.withValues(alpha: 0.4),
                        width: 4, // Bar width: 4
                        borderRadius: BorderRadius.zero,
                      ),
                    ],
                  );
                }),
              ),
              swapAnimationDuration: const Duration(milliseconds: 800),
              swapAnimationCurve: Curves.easeOut,
            ),
          ),
        ],
      ),
    );
  }
}
