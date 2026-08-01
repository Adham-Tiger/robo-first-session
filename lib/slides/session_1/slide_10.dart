import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide10Statements extends StatefulWidget {
  const Slide10Statements({super.key});

  @override
  State<Slide10Statements> createState() => _Slide10StatementsState();
}

class _Slide10StatementsState extends State<Slide10Statements> {
  bool _forgetSemicolon = false;
  bool _isRunning = false;
  String _consoleOutput = '';
  bool _hasRan = false;

  void _runCode() {
    setState(() {
      _isRunning = true;
      _hasRan = true;
    });

    Future.delayed(const Duration(milliseconds: 1000), () {
      setState(() {
        _isRunning = false;
        if (_forgetSemicolon) {
          _consoleOutput =
              "Error: Expected ';' after statement.\nCompilation failed.";
        } else {
          _consoleOutput = "Hello World!";
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Programming Statements",
      subtitle: "First Line of Code",
      child: Row(
        children: [
          // Left: Definition
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "What is a Statement?",
                            style: GoogleFonts.outfit(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonPurple,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "A statement is a single instruction that tells the computer what to do.",
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              height: 1.5,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Each statement is like one sentence in human language: it must end properly (with a semicolon ;) and make sense.",
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              height: 1.5,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Configuration check
                    CheckboxListTile(
                      title: Text(
                        "Simulate bug: Forget Semicolon ';'",
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "See what happens when you miss syntax rules",
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      activeColor: AppTheme.neonOrange,
                      value: _forgetSemicolon,
                      onChanged: (v) =>
                          setState(() => _forgetSemicolon = v ?? false),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right: Console Editor
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Code block Editor
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E293B),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.redAccent,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.amber,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "main.dart",
                              style: GoogleFonts.outfit(
                                color: AppTheme.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.firaCode(
                              fontSize: 14,
                              height: 1.6,
                              color: Colors.white,
                            ),
                            children: [
                              const TextSpan(
                                text: "void ",
                                style: TextStyle(color: Color(0xFFF43F5E)),
                              ),
                              const TextSpan(text: "main() {\n"),
                              const TextSpan(text: "  print("),
                              const TextSpan(
                                text: "\"Hello World!\"",
                                style: TextStyle(color: Color(0xFF34D399)),
                              ),
                              TextSpan(
                                text: _forgetSemicolon ? ")" : ");",
                                style: TextStyle(
                                  color: _forgetSemicolon
                                      ? Colors.redAccent
                                      : const Color.fromARGB(
                                          255,
                                          255,
                                          255,
                                          255,
                                        ),
                                  decoration: _forgetSemicolon
                                      ? TextDecoration.underline
                                      : TextDecoration.none,
                                  decorationColor: Colors.redAccent,
                                ),
                              ),
                              const TextSpan(text: "\n}"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Run Action Bar
                  Container(
                    color: const Color(0xFF0F172A),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _isRunning ? null : _runCode,
                          icon: _isRunning
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.black,
                                  ),
                                )
                              : Icon(Icons.play_arrow),
                          label: Text(
                            "Run Code",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.neonCyan,
                            foregroundColor: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Console Output
                  Container(
                    width: double.infinity,
                    height: 120,
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(16),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Console Output:",
                          style: GoogleFonts.outfit(
                            color: Colors.white30,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: _isRunning
                              ? Text(
                                  "Compiling and executing...",
                                  style: GoogleFonts.firaCode(
                                    fontSize: 13,
                                    color: AppTheme.textSecondary,
                                  ),
                                )
                              : Text(
                                  _hasRan
                                      ? _consoleOutput
                                      : "Click 'Run Code' to execute",
                                  style: GoogleFonts.firaCode(
                                    fontSize: 13,
                                    color: _forgetSemicolon && _hasRan
                                        ? Colors.redAccent
                                        : Colors.lightGreenAccent,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
