import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS212ConcreteMethodsConcept extends StatelessWidget {
  const SlideS212ConcreteMethodsConcept({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Concrete Methods in Dart",
      subtitle: "Why bind functions inside classes?",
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
                      Icon(Icons.code_rounded, color: AppTheme.neonCyan, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        "The Intuition: Why Place Methods Inside Classes?",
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
                    "• The Problem: In procedural C++ / struct code, functions lived globally outside the data (`movePoint(Point& p)`), making code fragmented and messy.\n"
                    "• The OOP Solution: Methods are defined DIRECTLY inside the class body.\n"
                    "• Implicit Access: Methods directly access internal fields (`x`, `y`) without passing pointer arguments.\n"
                    "• Dot Operator Invocation: Called seamlessly on the instance object: `point.convertToOrigin();`",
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

            // Code Syntax Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.codeBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.neonPurple.withValues(alpha: 0.5), width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Point2d Concrete Method Implementation:",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonPurple,
                    ),
                  ),
                  const SizedBox(height: 12),
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.firaCode(
                        fontSize: 14,
                        height: 1.5,
                        color: Colors.white,
                      ),
                      children: const [
                        TextSpan(text: "class "),
                        TextSpan(
                          text: "Point2d {\n",
                          style: TextStyle(color: Color(0xFF38BDF8)),
                        ),
                        TextSpan(text: "  double x, y;\n  "),
                        TextSpan(
                          text: "Point2d",
                          style: TextStyle(color: Color(0xFFFACC15)),
                        ),
                        TextSpan(text: "(this.x, this.y);\n\n  // Concrete Method inside class body:\n  "),
                        TextSpan(
                          text: "void ",
                          style: TextStyle(color: Color(0xFFF43F5E)),
                        ),
                        TextSpan(
                          text: "convertToOrigin",
                          style: TextStyle(color: Color(0xFF4ADE80)),
                        ),
                        TextSpan(text: "() {\n    x = 0.0;\n    y = 0.0;\n  }\n}\n\n"),
                        TextSpan(
                          text: "void ",
                          style: TextStyle(color: Color(0xFFF43F5E)),
                        ),
                        TextSpan(text: "main() {\n  "),
                        TextSpan(text: "Point2d p = Point2d(3.0, 4.0);\n  "),
                        TextSpan(
                          text: "p.convertToOrigin(); // Invocation\n",
                          style: TextStyle(color: Color(0xFF4ADE80)),
                        ),
                        TextSpan(text: "}"),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
          ],
        ),
      ),
    );
  }
}
