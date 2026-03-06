import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_theme.dart';
import '../data/dummy_data.dart';

class HeartRateCard extends StatefulWidget {
  const HeartRateCard({super.key});

  @override
  State<HeartRateCard> createState() => _HeartRateCardState();
}

class _HeartRateCardState extends State<HeartRateCard> {
  late Timer _timer;
  List<FlSpot> _spots = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _generateSparkline();
    
    // Animate waveform updating every 1 second
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        _generateSparkline();
      });
    });
  }

  void _generateSparkline() {
    _spots.clear();
    // Generate 20 random points for a jagged sparkline look
    for (int i = 0; i < 20; i++) {
       // Values between 0.0 and 2.0
      _spots.add(FlSpot(i.toDouble(), _random.nextDouble() * 2.0));
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140, // Match typical grid card height
      decoration: BoxDecoration(
        color: kCardBg,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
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
                    colors: [Color(0xFF63E984), Color(0xFF1DC948), Color(0xFF63E984)],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'lib/assets/icons/ic_heart_rate.svg',
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text('Heart Rate', style: TextStyle(fontFamily: 'Lufga', fontSize: 13, fontWeight: FontWeight.w500, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 12),
          
          // Metric
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: const [
              Text('143', style: TextStyle(fontFamily: 'Lufga', fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(width: 4),
              Text('bpm', style: TextStyle(fontFamily: 'Lufga', fontSize: 13, color: kTextSecondary)),
            ],
          ),
          const Spacer(),
          // Chart
          SizedBox(
            height: 60,
            child: LineChart(
              LineChartData(
                minY: -0.2,
                maxY: 2.2,
                minX: 0,
                maxX: 19,
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineTouchData: const LineTouchData(enabled: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: _spots,
                    isCurved: true,
                    curveSmoothness: 0.1,
                    color: kAccentGold,
                    barWidth: 2,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      checkToShowDot: (spot, barData) => spot.x == barData.spots.last.x,
                      getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                        radius: 5,
                        color: kAccentGold,
                        strokeWidth: 0,
                      ),
                    ),
                    belowBarData: BarAreaData(show: false),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
