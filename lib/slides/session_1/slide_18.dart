import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide18SwitchCase extends StatefulWidget {
  const Slide18SwitchCase({super.key});

  @override
  State<Slide18SwitchCase> createState() => _Slide18SwitchCaseState();
}

class _Slide18SwitchCaseState extends State<Slide18SwitchCase> {
  int _grade = 1;

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Control Flow: Switch Case",
      subtitle: "Multi-branch Selection",
      child: Row(
        children: [
          // Left: Explanation & Selection Buttons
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
                      "A switch statement allows us to compare a single variable against multiple potential values (cases). It is cleaner than multiple nested if-else conditions.",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        height: 1.6,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Each case must end with a break statement to exit the switch; otherwise, execution will fall through to subsequent cases.",
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        height: 1.5,
                        color: AppTheme.textSecondary,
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
                            "Select Grade:",
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [1, 2, 3, 4].map((val) {
                              final isSelected = _grade == val;
                              return Expanded(
                                child: ElevatedButton(
                                  onPressed: () => setState(() => _grade = val),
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
                                    "Grade $val",
                                    style: GoogleFonts.outfit(
                                      fontWeight: FontWeight.bold,
                                    ),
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
                                "Executed Output:",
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
                                  color: Colors.black38,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: Colors.white12),
                                ),
                                child: Text(
                                  _getOutputMessage(),
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.neonCyan,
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

          // Right: Visual Switch Code Tracing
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
                      "Switch Statement Trace:",
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildCodeLine("switch (grade) {", false),
                    _buildCodeLine("  case 1:", _grade == 1),
                    _buildCodeLine(
                      "    print(\"First year\");\n    break;",
                      _grade == 1,
                    ),
                    _buildCodeLine("  case 2:", _grade == 2),
                    _buildCodeLine(
                      "    print(\"Second year\");\n    break;",
                      _grade == 2,
                    ),
                    _buildCodeLine("  case 3:", _grade == 3),
                    _buildCodeLine(
                      "    print(\"Third year\");\n    break;",
                      _grade == 3,
                    ),
                    _buildCodeLine("  default:", _grade == 4),
                    _buildCodeLine("    print(\"Invalid year\");", _grade == 4),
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

  String _getOutputMessage() {
    switch (_grade) {
      case 1:
        return "First year";
      case 2:
        return "Second year";
      case 3:
        return "Third year";
      default:
        return "Invalid year";
    }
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
          fontSize: 12,
          fontWeight: isHighlighted ? FontWeight.bold : FontWeight.normal,
          color: isHighlighted ? Colors.white : AppTheme.textSecondary,
        ),
      ),
    );
  }
}
