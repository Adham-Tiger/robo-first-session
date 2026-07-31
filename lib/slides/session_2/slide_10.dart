import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS210FactoryConstructorsConcept extends StatelessWidget {
  const SlideS210FactoryConstructorsConcept({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Factory Constructors in Dart",
      subtitle: "Why use `factory`? Controlling Object Reuse & Cache",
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
                      Icon(Icons.precision_manufacturing_rounded, color: AppTheme.neonCyan, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        "The Intuition: Why Do Factory Constructors Exist?",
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
                    "• The Problem: Standard constructors in C++ / Dart ALWAYS force allocating a BRAND NEW instance on the heap.\n"
                    "• The Solution: A `factory` constructor gives you full control. It allows returning an existing, cached instance instead of creating duplicate objects!\n"
                    "• Key Power: Supports explicit `return` statements inside the constructor.\n"
                    "• Use Cases: Singletons, Image/Network Cache managers, and database connection pools.",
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
                    "Factory Constructor Implementation:",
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
                          text: "Logger {\n",
                          style: TextStyle(color: Color(0xFF38BDF8)),
                        ),
                        TextSpan(text: "  final String name;\n"),
                        TextSpan(text: "  static final Map<String, Logger> _cache = {};\n\n  "),
                        TextSpan(
                          text: "factory ",
                          style: TextStyle(color: Color(0xFFF43F5E)),
                        ),
                        TextSpan(
                          text: "Logger",
                          style: TextStyle(color: Color(0xFF38BDF8)),
                        ),
                        TextSpan(text: "(String name) {\n"),
                        TextSpan(text: "    // Return cached instance if it exists!\n"),
                        TextSpan(
                          text: "    return _cache.putIfAbsent(name, () => Logger._internal(name));\n",
                          style: TextStyle(color: Color(0xFFFACC15)),
                        ),
                        TextSpan(text: "  }\n\n  Logger._internal(this.name); // Private constructor\n}"),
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
