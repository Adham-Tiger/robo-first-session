import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS206ParameterizedConstructors extends StatelessWidget {
  const SlideS206ParameterizedConstructors({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Parameterized Constructors & `this` Keyword",
      subtitle: "Intuition: How initializing formals eliminate boilerplate code",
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
                      Icon(Icons.bolt_rounded, color: AppTheme.neonCyan, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        "The Intuition: Why use `this.x` in Dart?",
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
                    "• In traditional C++, you must write parameter names and assign them inside the body (`this->x = x;`).\n"
                    "• The `this` keyword refers to the current class instance.\n"
                    "• Dart Syntactic Sugar (Initializing Formals): Allows declaring parameters directly as `Point(this.x, this.y);`.\n"
                    "• Dart automatically assigns arguments to internal fields BEFORE the constructor body executes!",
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

            // Code Comparison
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildCodeBox(
                    title: "Verbose Assignment (Traditional C++)",
                    code: "class Point {\n  double x, y;\n\n  Point(double x, double y) {\n    this.x = x;\n    this.y = y;\n  }\n}\n\nvoid main() {\n  var p = Point(3.0, 4.0);\n}",
                    badgeColor: AppTheme.neonOrange,
                  ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildCodeBox(
                    title: "Dart Shorthand (Idiomatic & Clean)",
                    code: "class Point {\n  double x, y;\n\n  // Shorthand initializing formals!\n  Point(this.x, this.y);\n}\n\nvoid main() {\n  var p = Point(3.0, 4.0);\n}",
                    badgeColor: AppTheme.neonGreen,
                  ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCodeBox({
    required String title,
    required String code,
    required Color badgeColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.codeBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: badgeColor.withValues(alpha: 0.5), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: badgeColor,
            ),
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
