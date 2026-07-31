import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS214CastingConcept extends StatelessWidget {
  const SlideS214CastingConcept({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "OOP Type Casting: Upcasting vs. Downcasting",
      subtitle: "Why do we cast types, and how do we safely inspect objects?",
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
                      Icon(Icons.transform_rounded, color: AppTheme.neonPurple, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        "The Intuition: Why Do We Type Cast?",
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
                    "• Upcasting (Subclass → Superclass): Allows storing multiple specific types (Dog, Cat, Bird) in a single unified list (`List<Animal>`). It is ALWAYS safe and implicit!\n"
                    "• Downcasting (Superclass → Subclass): Allows recovering specific subclass capabilities (like making a Dog bark) after storing it as a general `Animal`.\n"
                    "• Safety Guard: Always test type using `is` keyword (`if (animal is Dog)`) before casting with `as` to avoid runtime crashes!",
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

            // Comparison Table
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.cardBg.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.neonCyan.withValues(alpha: 0.3),
                ),
              ),
              child: Table(
                border: TableBorder.all(
                  color: Colors.white12,
                  width: 1,
                  borderRadius: BorderRadius.circular(8),
                ),
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(4),
                  2: FlexColumnWidth(4),
                },
                children: [
                  // Header Row
                  TableRow(
                    decoration: BoxDecoration(
                      color: AppTheme.neonPurple.withValues(alpha: 0.2),
                    ),
                    children: [
                      _buildTableCell("Feature", isHeader: true),
                      _buildTableCell(
                        "Upcasting (Subclass → Superclass)",
                        isHeader: true,
                        color: AppTheme.neonCyan,
                      ),
                      _buildTableCell(
                        "Downcasting (Superclass → Subclass)",
                        isHeader: true,
                        color: AppTheme.neonOrange,
                      ),
                    ],
                  ),
                  // Row 1: Analogy
                  TableRow(
                    children: [
                      _buildTableCell("Analogy", isHeader: true),
                      _buildTableCell("Dog is viewed generally as an Animal"),
                      _buildTableCell("Animal is confirmed to be a Dog"),
                    ],
                  ),
                  // Row 2: Syntax
                  TableRow(
                    children: [
                      _buildTableCell("Syntax", isHeader: true),
                      _buildTableCell(
                        "Dog dog = Dog();\nAnimal animal = dog;",
                        isCode: true,
                      ),
                      _buildTableCell(
                        "Animal animal = Dog();\nif (animal is Dog) {\n  Dog dog = animal as Dog;\n}",
                        isCode: true,
                      ),
                    ],
                  ),
                  // Row 3: Safety
                  TableRow(
                    children: [
                      _buildTableCell("Safety", isHeader: true),
                      _buildTableCell("Always Safe (Implicit by compiler)"),
                      _buildTableCell("Risky (Requires explicit `is` check)"),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildTableCell(
    String text, {
    bool isHeader = false,
    bool isCode = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Text(
        text,
        style: isCode
            ? GoogleFonts.firaCode(
                fontSize: 13,
                color: color ?? Colors.white,
                height: 1.4,
              )
            : GoogleFonts.outfit(
                fontSize: isHeader ? 15 : 14,
                fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
                color: color ?? (isHeader ? AppTheme.neonCyan : AppTheme.textPrimary),
              ),
      ),
    );
  }
}
