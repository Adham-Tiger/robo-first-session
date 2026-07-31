import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS201Intro extends StatelessWidget {
  const SlideS201Intro({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Session 2",
      subtitle: "Object Oriented Programming in Dart",
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "02",
            style: GoogleFonts.outfit(
              fontSize: 120,
              fontWeight: FontWeight.w900,
              color: AppTheme.neonCyan.withValues(alpha: 0.15),
              height: 0.8,
            ),
          ).animate().fadeIn(duration: 800.ms).scale(),
          Text(
            "OOP & CLASS MECHANICS",
            style: GoogleFonts.outfit(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
              letterSpacing: 2,
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.2),
          const SizedBox(height: 12),
          Text(
            "Constructors, Methods, Type Casting & Exception Handling",
            style: GoogleFonts.outfit(
              fontSize: 18,
              color: AppTheme.textSecondary,
              letterSpacing: 1,
            ),
          ).animate().fadeIn(delay: 400.ms, duration: 800.ms),
          const SizedBox(height: 24),
          Container(
            width: 100,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.neonCyan,
              borderRadius: BorderRadius.circular(2),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.neonCyan.withValues(alpha: 0.6),
                  blurRadius: 10,
                )
              ],
            ),
          ).animate().scaleX(delay: 600.ms, duration: 600.ms),
        ],
      ),
    );
  }
}
