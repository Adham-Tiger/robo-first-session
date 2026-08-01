import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide36ThankYou extends StatelessWidget {
  const Slide36ThankYou({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Thank You!",
      subtitle: "End of Session 1",
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite, size: 100, color: AppTheme.neonPurple)
                .animate(
                  onPlay: (controller) => controller.repeat(reverse: true),
                )
                .scale(
                  begin: const Offset(1.0, 1.0),
                  end: const Offset(1.1, 1.1),
                  duration: 800.ms,
                  curve: Curves.easeInOut,
                ),
            const SizedBox(height: 30),
            Text(
              "Thank you for attending the Robotech Flutter Summer Training!",
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2),
            const SizedBox(height: 30),
            Text(
              "Presented by Flutter Head : Shady Atef",
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppTheme.neonPurple,
              ),
            ).animate().fadeIn(delay: 300.ms, duration: 800.ms).slideY(begin: 0.2),
            const SizedBox(height: 50),
            Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.cardBg.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppTheme.neonCyan.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Special Shout-out to",
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Adham Elnemr",
                        style: GoogleFonts.outfit(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.neonCyan,
                          letterSpacing: 2,
                          shadows: [
                            Shadow(
                              color: AppTheme.neonCyan.withValues(alpha: 0.5),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "for this interactive slide programming!",
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          color: AppTheme.neonGreen,
                        ),
                      ),
                    ],
                  ),
                )
                .animate()
                .fadeIn(delay: 500.ms, duration: 800.ms)
                .scale(begin: const Offset(0.8, 0.8)),
          ],
        ),
      ),
    );
  }
}
