import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS2_03ClassAndObjectConcept extends StatelessWidget {
  const SlideS2_03ClassAndObjectConcept({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Class Blueprint vs. Memory Objects",
      subtitle: "Intuition: How Stack Pointers Reference Heap Memory",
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
                  color: AppTheme.neonPurple.withValues(alpha: 0.4),
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.memory_rounded, color: AppTheme.neonPurple, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        "The Intuition: Class vs. Instance",
                        style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.neonPurple,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "• A Class is purely a blueprint (like an architectural blueprint for a building).\n"
                    "• An Object is a real, physical instance allocated in Heap Memory.\n"
                    "• Variable Reference (`Point p1`): Lives on the Stack and holds a memory address pointer (e.g. `0x1A4F`).\n"
                    "• Heap Allocation (`Point(3, 4)`): Allocates space for fields (`x=3`, `y=4`) inside the Heap.",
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

            // Bottom Section: Code Syntax & Stack/Heap Memory Diagram
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Code Syntax
                Expanded(
                  flex: 5,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.codeBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.neonCyan.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dart Class Declaration Syntax:",
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            color: AppTheme.neonCyan,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.firaCode(
                              fontSize: 14,
                              height: 1.6,
                              color: Colors.white,
                            ),
                            children: const [
                              TextSpan(
                                text: "class ",
                                style: TextStyle(color: Color(0xFFF43F5E)),
                              ),
                              TextSpan(
                                text: "Point {\n",
                                style: TextStyle(color: Color(0xFF38BDF8)),
                              ),
                              TextSpan(text: "  double x, y;\n\n"),
                              TextSpan(
                                text: "  Point",
                                style: TextStyle(color: Color(0xFFFACC15)),
                              ),
                              TextSpan(text: "(this.x, this.y);\n}\n\n"),
                              TextSpan(
                                text: "// Instantiation:\n",
                                style: TextStyle(color: Colors.grey),
                              ),
                              TextSpan(text: "var p1 = Point(3.0, 4.0);\n"),
                              TextSpan(text: "var p2 = Point(0.0, 0.0);"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
                ),
                const SizedBox(width: 20),

                // Memory Diagram
                Expanded(
                  flex: 5,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.neonGreen.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Stack vs. Heap Memory Layout",
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.neonGreen,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            // Stack Box
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppTheme.codeBg,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppTheme.neonPurple),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      "STACK",
                                      style: GoogleFonts.outfit(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.neonPurple,
                                      ),
                                    ),
                                    const Divider(color: Colors.white24),
                                    Text(
                                      "p1 -> 0x1A4F\np2 -> 0x8B22",
                                      style: GoogleFonts.firaCode(
                                        fontSize: 13,
                                        color: AppTheme.neonCyan,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Icon(Icons.arrow_forward_rounded, color: AppTheme.neonGreen),
                            const SizedBox(width: 10),
                            // Heap Box
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppTheme.codeBg,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppTheme.neonGreen),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      "HEAP",
                                      style: GoogleFonts.outfit(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.neonGreen,
                                      ),
                                    ),
                                    const Divider(color: Colors.white24),
                                    Text(
                                      "0x1A4F: (x:3, y:4)\n0x8B22: (x:0, y:0)",
                                      style: GoogleFonts.firaCode(
                                        fontSize: 13,
                                        color: Colors.amberAccent,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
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
