import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_theme.dart';

class SpO2Card extends StatefulWidget {
  const SpO2Card({super.key});

  @override
  State<SpO2Card> createState() => _SpO2CardState();
}

class _SpO2CardState extends State<SpO2Card> {
  late Timer _timer;
  double _targetValue = 0.0;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    // Initial fill animation
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          _targetValue = 89.0;
        });
      }
    });

    // Loop fluctuation fast for demo
    _timer = Timer.periodic(const Duration(milliseconds: 1500), (timer) {
      if (!mounted) return;
      setState(() {
        // Fluctuate wildly ±15%
        _targetValue = 89.0 + (_random.nextDouble() * 30 - 15);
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
      height: 140,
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
                    stops: [0.0, 0.5048, 1.0],
                    colors: [Color(0xFFB686F9), Color(0xFF9855F7), Color(0xFFB686F9)],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'lib/assets/icons/ic_spo2.svg',
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text('SpO2', style: TextStyle(fontFamily: 'Lufga', fontSize: 13, fontWeight: FontWeight.w500, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 12),
          
          // Metric
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: const [
              Text('89', style: TextStyle(fontFamily: 'Lufga', fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              Text('%', style: TextStyle(fontFamily: 'Lufga', fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
            ],
          ),
          
          const Spacer(),
          
          // Chart
          SizedBox(
            height: 80,
            width: double.infinity,
            child: TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 1500),
              curve: Curves.easeOut,
              tween: Tween<double>(begin: 0, end: _targetValue),
              builder: (context, value, child) {
                return CustomPaint(
                  painter: _SpO2GaugePainter(value),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SpO2GaugePainter extends CustomPainter {
  final double value; // 0 to 100

  _SpO2GaugePainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height); // Bottom center
    final radius = size.height * 0.9;
    
    // Draw the background arc (grey)
    final bgPaint = Paint()
      ..color = kDivider.withValues(alpha: 0.5)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi, // Start from the left (180 deg)
      pi, // Sweep 180 deg to the right (to 0/360 deg)
      false,
      bgPaint,
    );

    // Draw the progress arc (gold)
    final progressPaint = Paint()
      ..color = kAccentGold
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sweepAngle = (value / 100) * pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi,
      sweepAngle,
      false,
      progressPaint,
    );

    // Draw the needle
    final needlePaint = Paint()
      ..color = kAccentGold
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final needleAngle = pi + sweepAngle;
    final needleLength = radius - 5;
    final endPoint = Offset(
      center.dx + needleLength * cos(needleAngle),
      center.dy + needleLength * sin(needleAngle),
    );

    canvas.drawLine(center, endPoint, needlePaint);

    // Small center dot
    final dotPaint = Paint()
      ..color = kAccentGold
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 2, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _SpO2GaugePainter oldDelegate) {
    return oldDelegate.value != value;
  }
}
