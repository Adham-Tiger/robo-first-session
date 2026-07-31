import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS202OOPPrinciples extends StatelessWidget {
  const SlideS202OOPPrinciples({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Introduction to Object-Oriented Programming (OOP)",
      subtitle: "The Evolution: From C++ `struct` to Dart `class`",
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Banner: Core Intuition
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
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.neonCyan.withValues(alpha: 0.1),
                    blurRadius: 16,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline_rounded, color: AppTheme.neonCyan, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        "The Intuition: Why move beyond `struct`?",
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
                    "In C++, a `struct` is simply a container that groups raw data variables together. "
                    "However, functions live OUTSIDE the struct, and anyone can alter the data directly without validation. "
                    "Object-Oriented Programming (OOP) solves this by bundling Data (Fields) and Behavior (Methods) into a single, protected unit called a Class.",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      height: 1.6,
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.1),
            const SizedBox(height: 20),

            // Side-by-Side Code Comparison Cards
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left: C++ Struct
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.codeBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.redAccent.withValues(alpha: 0.5), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "C++ `struct` (Data Only)",
                              style: GoogleFonts.outfit(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.redAccent,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.redAccent.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "Unprotected & Fragmented",
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "struct Point {\n"
                          "  double x;\n"
                          "  double y;\n"
                          "};\n\n"
                          "// Function is external & detached:\n"
                          "void movePoint(Point& p, double dx) {\n"
                          "  p.x += dx;\n"
                          "}",
                          style: GoogleFonts.firaCode(
                            fontSize: 14,
                            color: const Color(0xFFFCA5A5),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
                ),
                const SizedBox(width: 20),

                // Right: Dart Class
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.codeBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.neonGreen.withValues(alpha: 0.6), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Dart `class` (Data + Methods)",
                              style: GoogleFonts.outfit(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.neonGreen,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.neonGreen.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "Encapsulated & Safe",
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.neonGreen,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "class Point {\n"
                          "  double x, y;\n"
                          "  Point(this.x, this.y); // Constructor\n\n"
                          "  // Method inside class body:\n"
                          "  void move(double dx) { x += dx; }\n"
                          "}",
                          style: GoogleFonts.firaCode(
                            fontSize: 14,
                            color: Colors.lightGreenAccent,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
