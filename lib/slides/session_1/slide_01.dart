import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide1Welcome extends StatelessWidget {
  const Slide1Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Welcome to Flutter Academy",
      subtitle: "Session 1",
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Glowing logo shield
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppTheme.neonCyan, AppTheme.neonPurple],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.neonCyan.withValues(alpha: 0.4),
                  blurRadius: 30,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(
              Icons.flash_on,
              size: 70,
              color: Colors.white,
            ),
          )
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.08, 1.08), duration: 1500.ms, curve: Curves.easeInOut)
              .custom(
                builder: (context, value, child) => Transform.rotate(
                  angle: value * 0.05,
                  child: child,
                ),
              ),
          const SizedBox(height: 40),
          Text(
            "ROBOTECH",
            style: GoogleFonts.outfit(
              fontSize: 56,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 8.0,
              shadows: [
                Shadow(
                  color: AppTheme.neonPurple.withValues(alpha: 0.5),
                  blurRadius: 15,
                )
              ],
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2),
          const SizedBox(height: 10),
          Text(
            "INTRODUCTION TO MOBILE DEVELOPMENT & DART BASICS",
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.neonCyan,
              letterSpacing: 2.0,
            ),
          ).animate().fadeIn(delay: 400.ms, duration: 800.ms).slideY(begin: 0.2),
          const SizedBox(height: 30),
          Text(
            "Press 'Next' or use right arrow key to start",
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: AppTheme.textSecondary,
              fontStyle: FontStyle.italic,
            ),
          ).animate(onPlay: (c) => c.repeat(reverse: true)).fadeIn(duration: 1000.ms),
        ],
      ),
    );
  }
}
