import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_theme.dart';
import '../data/dummy_data.dart';

class TempCard extends StatefulWidget {
  const TempCard({super.key});

  @override
  State<TempCard> createState() => _TempCardState();
}

class _TempCardState extends State<TempCard> {
  late Timer _timer;
  final Random _random = Random();
  double _maxX = 0.0;
  double _lastPointOffset = 0.0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          _maxX = 9.0;
        });
      }
    });

    // Jitter last point wildly every 800ms
    _timer = Timer.periodic(const Duration(milliseconds: 800), (timer) {
      if (!mounted) return;
      setState(() {
        _lastPointOffset = (_random.nextDouble() * 0.4) - 0.2; // ±0.2 variance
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
      height: 140, // Match typical grid card height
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
                    colors: [Color(0xFF99D0FF), Color(0xFF66B8FF), Color(0xFF99D0FF)],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'lib/assets/icons/ic_temp.svg',
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text('Temp', style: TextStyle(fontFamily: 'Lufga', fontSize: 13, fontWeight: FontWeight.w500, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: const [
              Text('36.6', style: TextStyle(fontFamily: 'Lufga', fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(width: 4),
              Text('°C', style: TextStyle(fontFamily: 'Lufga', fontSize: 13, color: kTextSecondary)),
            ],
          ),
          const Spacer(),
          SizedBox(
            height: 50, // Slightly reduced to prevent overflow
            child: TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 1500),
              curve: Curves.easeOut,
              tween: Tween<double>(begin: 0, end: _maxX),
              builder: (context, maxX, child) {
                // Adjust the last spot with the offset jitter
                final currentSpots = List<FlSpot>.from(DummyData.tempCurveData);
                if (currentSpots.isNotEmpty) {
                  currentSpots.last = FlSpot(
                    currentSpots.last.x, 
                    currentSpots.last.y + _lastPointOffset
                  );
                }

                return LineChart(
                  LineChartData(
                    minY: 35.5,
                    maxY: 37.0,
                    minX: 0,
                    maxX: maxX,
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    lineTouchData: const LineTouchData(enabled: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: currentSpots,
                        isCurved: true,
                        curveSmoothness: 0.4,
                        color: kAccentGold,
                        barWidth: 2.5,
                        dotData: FlDotData(
                          show: true,
                          checkToShowDot: (spot, barData) => spot.x == barData.spots.last.x,
                          getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                            radius: 4,
                            color: kAccentGold,
                            strokeWidth: 2,
                            strokeColor: kAccentGold.withValues(alpha: 0.3),
                          ),
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            colors: [
                              kAccentGold.withValues(alpha: 0.3),
                              kAccentGold.withValues(alpha: 0.0),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
