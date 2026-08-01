import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide26DividerOOP extends StatelessWidget {
  const Slide26DividerOOP({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Section 3",
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "03",
            style: GoogleFonts.outfit(
              fontSize: 120,
              fontWeight: FontWeight.w900,
              color: AppTheme.neonOrange.withValues(alpha: 0.15),
              height: 0.8,
            ),
          ).animate().fadeIn(duration: 800.ms).scale(),
          Text(
                "Introduction To OOP",
                style: GoogleFonts.outfit(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              )
              .animate()
              .fadeIn(delay: 200.ms, duration: 800.ms)
              .slideY(begin: 0.2),
          const SizedBox(height: 20),
          Container(
            width: 80,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.neonOrange,
              borderRadius: BorderRadius.circular(2),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.neonOrange.withValues(alpha: 0.6),
                  blurRadius: 10,
                ),
              ],
            ),
          ).animate().scaleX(delay: 400.ms, duration: 600.ms),
        ],
      ),
    );
  }
}
