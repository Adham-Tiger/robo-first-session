import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide24LateKeyword extends StatefulWidget {
  const Slide24LateKeyword({super.key});

  @override
  State<Slide24LateKeyword> createState() => _Slide24LateKeywordState();
}

class _Slide24LateKeywordState extends State<Slide24LateKeyword> {
  bool _isInitialized = false;
  final List<String> _consoleLogs = [];

  void _initializeVariable() {
    setState(() {
      _isInitialized = true;
      _consoleLogs.add("✅ Variable 'address' initialized to 'New York 2140'.");
    });
  }

  void _printVariable() {
    setState(() {
      if (!_isInitialized) {
        _consoleLogs.add(
          "💥 CRASH! LateInitializationError: Field 'address' has not been initialized!",
        );
      } else {
        _consoleLogs.add("📥 Output: New York 2140");
      }
    });
  }

  void _reset() {
    setState(() {
      _isInitialized = false;
      _consoleLogs.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "The Late Keyword",
      subtitle: "Dart Basics",
      action: _consoleLogs.isNotEmpty
          ? ElevatedButton.icon(
              onPressed: _reset,
              icon: Icon(Icons.refresh),
              label: const Text("Reset Test"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.neonPurple,
              ),
            )
          : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Explanations
          Expanded(
            flex: 4,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Lazy / Late Initialization",
                    style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonCyan,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "The late keyword tells Dart: 'I promise to initialize this variable before reading it. Trust me, compiler!'",
                    style: GoogleFonts.outfit(
                      color: AppTheme.textSecondary,
                      fontSize: 15,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildCodeBlock(
                    "late String address;\n\nvoid main() {\n  // Assigning value later\n  address = 'New York 2140';\n  print(address);\n}",
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "⚠️ Danger Zone:",
                    style: GoogleFonts.outfit(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "If you break your promise and read the variable before giving it a value, your program will crash at runtime with a LateInitializationError.",
                    style: GoogleFonts.outfit(
                      color: AppTheme.textSecondary,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 32),
          // Interactive Console / Control panel
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // Control Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _initializeVariable,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isInitialized
                              ? Colors.grey
                              : AppTheme.neonCyan,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          "1. Assign Address",
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _printVariable,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.neonPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          "2. Print Address",
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Console
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "CONSOLE OUTPUT:",
                          style: GoogleFonts.outfit(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _consoleLogs.length,
                            itemBuilder: (context, index) {
                              final log = _consoleLogs[index];
                              Color logColor = Colors.white;
                              if (log.startsWith("✅"))
                                logColor = AppTheme.neonGreen;
                              if (log.startsWith("💥"))
                                logColor = Colors.redAccent;
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Text(
                                  log,
                                  style: GoogleFonts.firaCode(
                                    color: logColor,
                                    fontSize: 13,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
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

  Widget _buildCodeBlock(String code) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Text(
        code,
        style: GoogleFonts.firaCode(
          fontSize: 13,
          height: 1.4,
          color: Colors.white70,
        ),
      ),
    );
  }
}
