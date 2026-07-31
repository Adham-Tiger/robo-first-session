import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS205ConstructorsIntro extends StatelessWidget {
  const SlideS205ConstructorsIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Constructors: Initializing Object State",
      subtitle: "Why do Constructors exist and how do they protect memory?",
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Large Intuition Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppTheme.cardBg.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.neonCyan.withValues(alpha: 0.4),
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.build_rounded, color: AppTheme.neonCyan, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        "The Intuition: Why Do Constructors Exist?",
                        style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.neonCyan,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "• The Problem: In C++ `struct`, declaring `Point p;` leaves `p.x` containing uninitialized random garbage memory.\n"
                    "• The Solution: A Constructor guarantees an object is born in a valid, fully initialized state.\n"
                    "• Trigger: Runs automatically whenever `Point(...)` is executed.\n"
                    "• Default Rule: If you write NO constructor, Dart automatically provides an implicit default 0-argument constructor.",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      height: 1.6,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms),
            const SizedBox(height: 20),

            // Side-by-Side Code Examples
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildCodeCard(
                    title: "1. Implicit Default Constructor",
                    subtitle: "Auto-created by Dart",
                    code: "class Point {\n  double? x;\n  double? y;\n  // Dart creates Point(); implicitly\n}\n\nvoid main() {\n  var p = Point(); // x = null, y = null\n}",
                    accentColor: AppTheme.neonCyan,
                  ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildCodeCard(
                    title: "2. Explicit Default Constructor",
                    subtitle: "Custom zero-argument initializer",
                    code: "class Point {\n  double x, y;\n\n  Point() {\n    x = 0.0;\n    y = 0.0;\n  }\n}\n\nvoid main() {\n  var p = Point(); // x = 0.0, y = 0.0\n}",
                    accentColor: AppTheme.neonPurple,
                  ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCodeCard({
    required String title,
    required String subtitle,
    required String code,
    required Color accentColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.codeBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withValues(alpha: 0.5), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: accentColor,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            code,
            style: GoogleFonts.firaCode(
              fontSize: 14,
              color: Colors.white,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
