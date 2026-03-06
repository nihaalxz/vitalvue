import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class ActionButtonsRow extends StatefulWidget {
  const ActionButtonsRow({super.key});

  @override
  State<ActionButtonsRow> createState() => _ActionButtonsRowState();
}

class _ActionButtonsRowState extends State<ActionButtonsRow> {
  bool _isFlagPressed = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Take Action Button
        Expanded(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF2C2520), // Dark tint
                border: Border.all(color: const Color(0xFF8C6A46), width: 1.5), // Muted gold border
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Take Action',
                style: TextStyle(fontFamily: 'Lufga', fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Flag Doctor Button
        Expanded(
          child: GestureDetector(
            onTapDown: (_) => setState(() => _isFlagPressed = true),
            onTapUp: (_) => setState(() => _isFlagPressed = false),
            onTapCancel: () => setState(() => _isFlagPressed = false),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFC79E5E), Color(0xFFA57D42)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Flag Doctor',
                style: TextStyle(fontFamily: 'Lufga', fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ).animate(target: _isFlagPressed ? 1 : 0).scale(begin: const Offset(1, 1), end: const Offset(0.97, 0.97), duration: 100.ms),
          ),
        ),
      ],
    );
  }
}
