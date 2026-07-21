import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide22VarDynamic extends StatefulWidget {
  const Slide22VarDynamic({super.key});

  @override
  State<Slide22VarDynamic> createState() => _Slide22VarDynamicState();
}

class _Slide22VarDynamicState extends State<Slide22VarDynamic> {
  String _selectedMode = "var"; // var, dynamic
  bool _attemptReassign = false;

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Var vs Dynamic",
      subtitle: "Dart Type Inference",
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left side: Explanations
          Expanded(
            flex: 4,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Type inference: Fixed vs Flexible",
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonCyan,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildModeDescription(
                    "var",
                    "Type is fixed after assignment",
                    "• Once the type is set by Dart from the initial value, it cannot change later.\n• Still type-safe (checked at compile-time).",
                  ),
                  const SizedBox(height: 16),
                  _buildModeDescription(
                    "dynamic",
                    "Type can change at any time",
                    "• The type check happens at runtime instead of compile time.\n• Offers ultimate flexibility but loses compiler safety checks.",
                  ),
                  const SizedBox(height: 24),
                  // Toggle mode
                  Row(
                    children: [
                      _buildToggleBtn("var", "var Mode"),
                      const SizedBox(width: 12),
                      _buildToggleBtn("dynamic", "dynamic Mode"),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 32),
          // Right side: Compiler Sandbox
          Expanded(
            flex: 5,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _selectedMode == "var"
                      ? AppTheme.neonPurple.withValues(alpha: 0.3)
                      : AppTheme.neonCyan.withValues(alpha: 0.3),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Compiler header
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: const BoxDecoration(
                        color: Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "MOCK COMPILER",
                            style: GoogleFonts.firaCode(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "Auto-Compile",
                                style: GoogleFonts.outfit(
                                  color: Colors.grey,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Icon(Icons.circle, size: 8, color: Colors.green),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Editor / Code
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildCodeLine(1, "void main() {", Colors.grey),
                          _buildCodeLine(
                            2,
                            "  $_selectedMode name = \"Shady\"; // Assigned a String",
                            Colors.white,
                          ),
                          if (_attemptReassign) ...[
                            _buildCodeLine(
                              3,
                              "  name = 20; // Reassigning to an Integer",
                              _selectedMode == "var"
                                  ? Colors.red
                                  : Colors.white,
                              hasUnderline: _selectedMode == "var",
                            ),
                            _buildCodeLine(4, "  print(name);", Colors.white),
                          ],
                          _buildCodeLine(5, "}", Colors.grey),

                          // const Spacer(),
                          Divider(color: Colors.white12),
                          const SizedBox(height: 8),
                          Text(
                            "CONSOLE OUTPUT / DIAGNOSTICS:",
                            style: GoogleFonts.outfit(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildDiagnosticsConsole(),
                        ],
                      ),
                    ),
                    // Sandbox Controls
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Color(0xFF111111),
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Step 2: Try to reassign type",
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                _attemptReassign = !_attemptReassign;
                              });
                            },
                            icon: Icon(
                              _attemptReassign ? Icons.undo : Icons.play_arrow,
                            ),
                            label: Text(
                              _attemptReassign
                                  ? "Undo Reassign"
                                  : "Reassign to int",
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _attemptReassign
                                  ? Colors.deepOrange
                                  : AppTheme.neonPurple,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildModeDescription(String mode, String title, String points) {
    final active = _selectedMode == mode;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: active
            ? AppTheme.cardBg.withValues(alpha: 0.6)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: active
              ? AppTheme.neonCyan.withValues(alpha: 0.3)
              : Colors.transparent,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: mode == "var"
                      ? AppTheme.neonPurple.withValues(alpha: 0.15)
                      : AppTheme.neonCyan.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  mode,
                  style: GoogleFonts.firaCode(
                    color: mode == "var"
                        ? AppTheme.neonPurple
                        : AppTheme.neonCyan,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            points,
            style: GoogleFonts.outfit(
              color: AppTheme.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleBtn(String mode, String label) {
    final active = _selectedMode == mode;
    return ChoiceChip(
      label: Text(
        label,
        style: GoogleFonts.outfit(
          fontWeight: FontWeight.bold,
          color: active ? Colors.black : Colors.white,
        ),
      ),
      selected: active,
      onSelected: (sel) {
        if (sel) {
          setState(() {
            _selectedMode = mode;
          });
        }
      },
      selectedColor: mode == "var" ? AppTheme.neonPurple : AppTheme.neonCyan,
      backgroundColor: AppTheme.cardBg,
    );
  }

  Widget _buildCodeLine(
    int lineNum,
    String code,
    Color textColor, {
    bool hasUnderline = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            child: Text(
              lineNum.toString(),
              style: GoogleFonts.firaCode(color: Colors.white24, fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              code,
              style: GoogleFonts.firaCode(
                color: textColor,
                fontSize: 14,
                decoration: hasUnderline
                    ? TextDecoration.underline
                    : TextDecoration.none,
                decorationColor: Colors.red,
                decorationStyle: TextDecorationStyle.wavy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiagnosticsConsole() {
    if (!_attemptReassign) {
      return Row(
        children: [
          Icon(Icons.check_circle, color: Colors.green, size: 16),
          const SizedBox(width: 8),
          Text(
            "No errors. Click 'Reassign to int' to test compiler.",
            style: GoogleFonts.outfit(color: Colors.green, fontSize: 14),
          ),
        ],
      );
    }

    if (_selectedMode == "var") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.error, color: Colors.redAccent, size: 18),
              const SizedBox(width: 8),
              Text(
                "Compile-Time Error! ❌",
                style: GoogleFonts.outfit(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            "• line 3: A value of type 'int' can't be assigned to a variable of type 'String'.\n• Dart prevents this compile-time error because 'var' fixed the type to 'String' on line 2.",
            style: GoogleFonts.firaCode(
              color: Colors.redAccent.withValues(alpha: 0.8),
              fontSize: 13,
            ),
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle, color: AppTheme.neonGreen, size: 18),
              const SizedBox(width: 8),
              Text(
                "Run Success! ✅",
                style: GoogleFonts.outfit(
                  color: AppTheme.neonGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            "• Value successfully updated to 20.\n• Variable type changed from String to int at runtime.",
            style: GoogleFonts.firaCode(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      );
    }
  }
}
