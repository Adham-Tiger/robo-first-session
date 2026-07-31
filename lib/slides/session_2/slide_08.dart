import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS208NamedConstructorsConcept extends StatelessWidget {
  const SlideS208NamedConstructorsConcept({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Named Constructors in Dart",
      subtitle: "Why use Named Constructors? Solving C++ overloading limitations.",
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
                      Icon(Icons.label_important_outline_rounded, color: AppTheme.neonCyan, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        "The Intuition: Why Do Named Constructors Exist?",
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
                    "• The C++ Problem: In C++, overloading requires different parameter types. But if two constructors accept the same types (e.g., `(double, double)` for Cartesian vs Polar coordinates), C++ fails to compile!\n"
                    "• The Dart Solution: Named Constructors (`ClassName.identifier()`).\n"
                    "• Self-Documenting Intent: `Point.origin()` is far clearer than passing mysterious literals like `Point(0, 0)`.\n"
                    "• Flexible Creation: Allows multiple constructors with identical signature parameter types.",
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
                    "Point Class with Named Constructors:",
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
                          text: "Point {\n",
                          style: TextStyle(color: Color(0xFF38BDF8)),
                        ),
                        TextSpan(text: "  double x, y;\n\n  "),
                        TextSpan(
                          text: "Point",
                          style: TextStyle(color: Color(0xFFFACC15)),
                        ),
                        TextSpan(text: "(this.x, this.y); // Standard Constructor\n\n  "),
                        TextSpan(
                          text: "Point.origin",
                          style: TextStyle(color: Color(0xFF4ADE80)),
                        ),
                        TextSpan(text: "() : x = 0.0, y = 0.0; // Named Constructor 1\n\n  "),
                        TextSpan(
                          text: "Point.alongXAxis",
                          style: TextStyle(color: Color(0xFFF43F5E)),
                        ),
                        TextSpan(text: "(double x) : x = x, y = 0.0; // Named Constructor 2\n}\n\n"),
                        TextSpan(text: "void main() {\n"),
                        TextSpan(text: "  var p1 = Point.origin();\n"),
                        TextSpan(text: "  var p2 = Point.alongXAxis(5.0);\n}"),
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
