import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/patient_header.dart';
import '../widgets/vitals_grid.dart';
import '../widgets/action_buttons_row.dart';
import '../widgets/clinical_alerts_section.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int delayStrata = 0;
    
    // A helper to apply staggered slide-up fade-in to the main sections
    Widget stagger(Widget child) {
      final w = child
          .animate()
          .fadeIn(delay: Duration(milliseconds: delayStrata * 100), duration: 500.ms)
          .slideY(begin: 0.1, end: 0, delay: Duration(milliseconds: delayStrata * 100), duration: 500.ms, curve: Curves.easeOut);
      delayStrata++;
      return w;
    }

    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              stagger(const PatientHeader()),
              const SizedBox(height: 12),
              stagger(const VitalsGrid()),
              const SizedBox(height: 16),
              stagger(const ActionButtonsRow()),
              const SizedBox(height: 16),
              stagger(const ClinicalAlertsSection()),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
