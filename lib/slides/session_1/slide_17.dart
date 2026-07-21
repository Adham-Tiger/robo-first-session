import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide17Ternary extends StatefulWidget {
  const Slide17Ternary({super.key});

  @override
  State<Slide17Ternary> createState() => _Slide17TernaryState();
}

class _Slide17TernaryState extends State<Slide17Ternary> {
  int _x = 1;

  @override
  Widget build(BuildContext context) {
    final isEqual = _x == 3;

    return SlideBase(
      title: "Control Flow: Ternary Operator",
      subtitle: "Shorthand If-Else",
      child: Row(
        children: [
          // Left: Explanation & Input Switcher
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "The ternary operator is a short way to write if-else statements. It takes three operands: a condition, a result if true, and a result if false.",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        height: 1.6,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Text(
                        "Syntax:\ncondition ? value_if_true : value_if_false;",
                        style: GoogleFonts.firaCode(
                          fontSize: 14,
                          color: AppTheme.neonCyan,
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Interactive Controller Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Select value of x:",
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [1, 2, 3].map((val) {
                              final isSelected = _x == val;
                              return ElevatedButton(
                                onPressed: () => setState(() => _x = val),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isSelected
                                      ? AppTheme.neonCyan
                                      : Colors.white10,
                                  foregroundColor: isSelected
                                      ? Colors.black
                                      : Colors.white70,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  "x = $val",
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Condition (x == 3):",
                                style: GoogleFonts.outfit(
                                  fontSize: 13,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                              Text(
                                isEqual ? "TRUE" : "FALSE",
                                style: GoogleFonts.outfit(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: isEqual
                                      ? AppTheme.neonGreen
                                      : AppTheme.neonOrange,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right: Visual Sandbox showing the branch taken
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Compiler View:",
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Complete single-line code
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "(x == 3) ? print(\"x = 3\") : print(\"not equal 3\");",
                        style: GoogleFonts.firaCode(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Visual representation of the statement
                    Column(
                      children: [
                        // Condition box
                        _buildBlock(
                          "Condition: ( $_x == 3 )",
                          true,
                          Colors.white24,
                        ),
                        const SizedBox(height: 12),
                        Icon(Icons.arrow_downward, color: Colors.white24),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  _buildBlock(
                                    "True Branch",
                                    isEqual,
                                    AppTheme.neonGreen,
                                  ),
                                  const SizedBox(height: 8),
                                  _buildOutputBlock(
                                    "print(\"x = 3\")",
                                    isEqual,
                                    AppTheme.neonGreen,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                children: [
                                  _buildBlock(
                                    "False Branch",
                                    !isEqual,
                                    AppTheme.neonOrange,
                                  ),
                                  const SizedBox(height: 8),
                                  _buildOutputBlock(
                                    "print(\"not equal 3\")",
                                    !isEqual,
                                    AppTheme.neonOrange,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlock(String label, bool active, Color color) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: active ? color.withValues(alpha: 0.15) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: active ? color : Colors.white12,
          width: active ? 1.5 : 1.0,
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 14,
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
            color: active ? Colors.white : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildOutputBlock(String code, bool active, Color color) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: active ? Colors.black87 : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: active ? color.withValues(alpha: 0.5) : Colors.transparent,
        ),
      ),
      child: Center(
        child: Text(
          code,
          style: GoogleFonts.firaCode(
            fontSize: 11,
            color: active
                ? color
                : AppTheme.textSecondary.withValues(alpha: 0.3),
            decoration: active
                ? TextDecoration.none
                : TextDecoration.lineThrough,
          ),
        ),
      ),
    );
  }
}
