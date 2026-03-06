import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class PatientHeader extends StatelessWidget {
  const PatientHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1
        Row(
          children: [
            const Text(
              'Robert Chen',
              style: TextStyle(fontFamily: 'Lufga', fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: kCriticalRed.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: kCriticalRed.withValues(alpha: 0.3)),
              ),
              child: const Text(
                'Critical',
                style: TextStyle(fontFamily: 'Lufga', fontSize: 12, fontWeight: FontWeight.bold, color: kCriticalRed),
              ),
            ),
            const Spacer(),
            const Icon(Icons.more_vert, color: Colors.white),
          ],
        ),
        const SizedBox(height: 16),
        
        // Row 2
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(color: kDivider, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Patient ID: PAT10', style: TextStyle(fontFamily: 'Lufga', fontSize: 12, color: kTextSecondary)),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text('|', style: TextStyle(color: kDivider)),
              ),
              const Text('Room no : 11', style: TextStyle(fontFamily: 'Lufga', fontSize: 12, color: kTextSecondary)),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Row 3
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: const [
                Text('Connected since:', style: TextStyle(fontFamily: 'Lufga', fontSize: 12, color: kTextSecondary)),
                SizedBox(width: 4),
                Text('10:42 AM', style: TextStyle(fontFamily: 'Lufga', fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
              ],
            ),
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: kCriticalRed,
                    shape: BoxShape.circle,
                  ),
                )
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.2, 1.2), duration: 800.ms, curve: Curves.easeInOut)
                  .then()
                  .scale(begin: const Offset(1.2, 1.2), end: const Offset(0.8, 0.8), duration: 800.ms, curve: Curves.easeInOut),
                const SizedBox(width: 6),
                const Text('Disconnected', style: TextStyle(fontFamily: 'Lufga', fontSize: 12, color: Colors.white)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
