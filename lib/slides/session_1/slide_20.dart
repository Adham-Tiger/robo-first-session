import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide20WhileLoop extends StatefulWidget {
  const Slide20WhileLoop({super.key});

  @override
  State<Slide20WhileLoop> createState() => _Slide20WhileLoopState();
}

class _Slide20WhileLoopState extends State<Slide20WhileLoop> {
  bool _hasRun = false;
  int _whileCounter = 0;
  int _doWhileCounter = 0;
  final List<String> _whileConsole = [];
  final List<String> _doWhileConsole = [];

  void _runSimulator() {
    setState(() {
      _hasRun = true;
      _whileCounter = 0;
      _doWhileCounter = 0;
      _whileConsole.clear();
      _doWhileConsole.clear();

      // Simulating: while(false)
      _whileConsole.add("// Checking while condition (false)");
      _whileConsole.add("// Loop skipped (0 executions)");

      // Simulating: do ... while(false)
      _doWhileConsole.add("// Entering do block...");
      _doWhileCounter = 1;
      _doWhileConsole.add("print(\"just one loop\"); -> executed!");
      _doWhileConsole.add("// Checking condition (false)");
      _doWhileConsole.add("// Loop exited (1 execution)");
    });
  }

  void _resetSimulator() {
    setState(() {
      _hasRun = false;
      _whileCounter = 0;
      _doWhileCounter = 0;
      _whileConsole.clear();
      _doWhileConsole.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Loops: While & Do-While",
      subtitle: "Conditional Repetition",
      child: Column(
        children: [
          // Intro Section
          Text(
            "While loops run as long as a condition remains true. The key difference is when the condition is checked:",
            style: GoogleFonts.outfit(
              fontSize: 16,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "While is entry-controlled (checks first), while Do-While is exit-controlled (executes once before checking).",
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 16),

          // Controller button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _hasRun ? _resetSimulator : _runSimulator,
                icon: Icon(_hasRun ? Icons.refresh : Icons.play_arrow),
                label: Text(
                  _hasRun ? "Reset Test" : "Run Comparison (Condition = false)",
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.neonCyan,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Two comparative columns
          Expanded(
            child: Row(
              children: [
                // Left Column: While Loop
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _hasRun
                                ? "While Loop (Entry-Controlled) [Ran: $_whileCounter times]"
                                : "While Loop (Entry-Controlled)",
                            style: GoogleFonts.outfit(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonPurple,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "void main() {\n  bool condition = false;\n  while (condition) {\n    print(\"infinite Loop\");\n  }\n}",
                              style: GoogleFonts.firaCode(
                                fontSize: 12,
                                color: Colors.white70,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Console Output:",
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: _whileConsole.isEmpty
                                ? Center(
                                    child: Text(
                                      "Console Empty. Click Run Button",
                                      style: GoogleFonts.firaCode(
                                        fontSize: 11,
                                        color: Colors.white24,
                                      ),
                                    ),
                                  )
                                : ListView.builder(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: _whileConsole.length,
                                    itemBuilder: (context, index) {
                                      return Text(
                                        _whileConsole[index],
                                        style: GoogleFonts.firaCode(
                                          fontSize: 11,
                                          color:
                                              _whileConsole[index].startsWith(
                                                "//",
                                              )
                                              ? Colors.white30
                                              : AppTheme.neonCyan,
                                        ),
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Right Column: Do-While Loop
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(left: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _hasRun
                                ? "Do-While Loop (Exit-Controlled) [Ran: $_doWhileCounter time]"
                                : "Do-While Loop (Exit-Controlled)",
                            style: GoogleFonts.outfit(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonGreen,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "void main() {\n  bool condition = false;\n  do {\n    print(\"just one loop\");\n  } while (condition);\n}",
                              style: GoogleFonts.firaCode(
                                fontSize: 12,
                                color: Colors.white70,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Console Output:",
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: _doWhileConsole.isEmpty
                                ? Center(
                                    child: Text(
                                      "Console Empty",
                                      style: GoogleFonts.firaCode(
                                        fontSize: 11,
                                        color: Colors.white24,
                                      ),
                                    ),
                                  )
                                : ListView.builder(
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: _doWhileConsole.length,
                                    itemBuilder: (context, index) {
                                      return Text(
                                        _doWhileConsole[index],
                                        style: GoogleFonts.firaCode(
                                          fontSize: 11,
                                          color:
                                              _doWhileConsole[index].startsWith(
                                                "//",
                                              )
                                              ? Colors.white30
                                              : AppTheme.neonCyan,
                                        ),
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
