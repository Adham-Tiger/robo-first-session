import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide16IfElse extends StatefulWidget {
  const Slide16IfElse({super.key});

  @override
  State<Slide16IfElse> createState() => _Slide16IfElseState();
}

class _Slide16IfElseState extends State<Slide16IfElse> {
  double _age = 16;

  @override
  Widget build(BuildContext context) {
    final canVote = _age >= 18;

    return SlideBase(
      title: "Control Flow: If & Else",
      subtitle: "Making Decisions in Code",
      child: Row(
        children: [
          // Left Side: Explanation & Interactive Simulator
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
                      "We use if/else statements to make decisions in our program. The computer executes code blocks only when their conditions are met.",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        height: 1.6,
                        color: AppTheme.textPrimary,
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
                            "Simulator Input: age = ${_age.toInt()}",
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonCyan,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Slider(
                            value: _age,
                            min: 5,
                            max: 60,
                            activeColor: AppTheme.neonCyan,
                            inactiveColor: Colors.white12,
                            onChanged: (val) {
                              setState(() {
                                _age = val;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Resulting Output:",
                                style: GoogleFonts.outfit(
                                  fontSize: 13,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: canVote
                                      ? AppTheme.neonGreen.withValues(
                                          alpha: 0.1,
                                        )
                                      : AppTheme.neonOrange.withValues(
                                          alpha: 0.1,
                                        ),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: canVote
                                        ? AppTheme.neonGreen
                                        : AppTheme.neonOrange,
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  canVote
                                      ? "You can vote!"
                                      : "Too young to vote.",
                                  style: GoogleFonts.outfit(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: canVote
                                        ? AppTheme.neonGreen
                                        : AppTheme.neonOrange,
                                  ),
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

          // Right Side: Code Highlight Viewer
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
                      "Dart Compiler Execution Trace:",
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildCodeLine("void main() {", false),
                    _buildCodeLine("  int age = ${_age.toInt()};", false),
                    _buildCodeLine("  if (age >= 18) {", canVote),
                    _buildCodeLine("    print(\"You can vote!\");", canVote),
                    _buildCodeLine("  } else {", !canVote),
                    _buildCodeLine(
                      "    print(\"Too young to vote.\");",
                      !canVote,
                    ),
                    _buildCodeLine("  }", false),
                    _buildCodeLine("}", false),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeLine(String line, bool isHighlighted) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: isHighlighted
            ? AppTheme.neonCyan.withValues(alpha: 0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isHighlighted ? AppTheme.neonCyan : Colors.transparent,
          width: 1,
        ),
      ),
      child: Text(
        line,
        style: GoogleFonts.firaCode(
          fontSize: 13,
          fontWeight: isHighlighted ? FontWeight.bold : FontWeight.normal,
          color: isHighlighted ? Colors.white : AppTheme.textSecondary,
        ),
      ),
    );
  }
}
