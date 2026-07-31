import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS216ExceptionHandlingConcept extends StatelessWidget {
  const SlideS216ExceptionHandlingConcept({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Exception Handling: Try, Catch, & Finally",
      subtitle: "Why do we handle exceptions? Shielding apps from crashes.",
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
                  color: AppTheme.neonGreen.withValues(alpha: 0.4),
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.security_rounded, color: AppTheme.neonGreen, size: 28),
                      const SizedBox(width: 12),
                      Text(
                        "The Intuition: Why Do We Need Exception Handling?",
                        style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.neonGreen,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "• The Problem: In real applications, invalid user input (e.g. entering letters into a number field) or broken network requests cause unhandled runtime exceptions that terminate/crash the app instantly.\n"
                    "• The Solution: `try-catch-finally` blocks shield your application.\n"
                    "• `try`: Surrounds risky code that might throw an error.\n"
                    "• `catch(e)`: Catches the error object, preventing crash and showing friendly user feedback.\n"
                    "• `finally`: ALWAYS runs cleanup tasks (e.g. closing database handles or hiding loading spinners).",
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

            // Syntax Code Box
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
                    "Try-Catch-Finally Implementation Syntax:",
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
                        TextSpan(
                          text: "void ",
                          style: TextStyle(color: Color(0xFFF43F5E)),
                        ),
                        TextSpan(text: "main() {\n  "),
                        TextSpan(
                          text: "try ",
                          style: TextStyle(color: Color(0xFFF43F5E)),
                        ),
                        TextSpan(text: "{\n    "),
                        TextSpan(
                          text: "double distance = double.parse(userInput);\n",
                          style: TextStyle(color: Color(0xFF38BDF8)),
                        ),
                        TextSpan(text: "    print('Double Distance: \${distance * 2}');\n  } "),
                        TextSpan(
                          text: "catch",
                          style: TextStyle(color: Color(0xFFF43F5E)),
                        ),
                        TextSpan(text: "(e) {\n    "),
                        TextSpan(
                          text: "print('Caught Exception safely: \$e');\n",
                          style: TextStyle(color: Color(0xFFFACC15)),
                        ),
                        TextSpan(text: "  } "),
                        TextSpan(
                          text: "finally ",
                          style: TextStyle(color: Color(0xFFF43F5E)),
                        ),
                        TextSpan(text: "{\n    "),
                        TextSpan(
                          text: "print('Cleanup complete. App is running smoothly!');\n",
                          style: TextStyle(color: Color(0xFF4ADE80)),
                        ),
                        TextSpan(text: "  }\n}"),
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
