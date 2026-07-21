import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide23ConstFinal extends StatefulWidget {
  const Slide23ConstFinal({super.key});

  @override
  State<Slide23ConstFinal> createState() => _Slide23ConstFinalState();
}

class _Slide23ConstFinalState extends State<Slide23ConstFinal> {
  bool _runFinal = false;
  bool _runConst = false;
  String _finalOutput = "";
  String _constOutput = "";

  void _compileFinal() {
    setState(() {
      _runFinal = true;
      _finalOutput =
          "📅 Current Time calculated: ${DateTime.now().toLocal().toString().substring(11, 19)}";
    });
  }

  void _compileConst() {
    setState(() {
      _runConst = true;
      _constOutput =
          "❌ Compile Error: Const variables must be initialized with a constant value.\n'DateTime.now()' is evaluated at runtime!";
    });
  }

  void _reset() {
    setState(() {
      _runFinal = false;
      _runConst = false;
      _finalOutput = "";
      _constOutput = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Const vs Final",
      subtitle: "Dart Immuta-Constants",
      action: (_runFinal || _runConst)
          ? ElevatedButton.icon(
              onPressed: _reset,
              icon: Icon(Icons.refresh),
              label: const Text("Reset Test"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.neonPurple,
              ),
            )
          : null,
      child: Column(
        children: [
          // Upper panel: core definitions
          Row(
            children: [
              Expanded(
                child: _buildCard(
                  "final",
                  "Runtime Constant",
                  "Value is fixed at runtime. You can declare it now and calculate the actual value later when the app is running.",
                  AppTheme.neonCyan,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildCard(
                  "const",
                  "Compile-Time Constant",
                  "Value must be known before running. The compiler writes the value directly into the executable binary.",
                  AppTheme.neonPurple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Lower panel: Interactive Simulation
          Expanded(
            child: Row(
              children: [
                // Final Test Block
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _runFinal
                            ? AppTheme.neonGreen.withValues(alpha: 0.3)
                            : Colors.white12,
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "TEST CASE 1: Using final",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonCyan,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildCodeBlock(
                            "final time = DateTime.now();\nprint(time);",
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _runFinal ? null : _compileFinal,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.neonCyan,
                              foregroundColor: Colors.black,
                            ),
                            child: const Text("Compile & Run 'final'"),
                          ),
                          const SizedBox(height: 12),
                          if (_runFinal)
                            Text(
                              _finalOutput,
                              style: GoogleFonts.firaCode(
                                color: AppTheme.neonGreen,
                                fontSize: 13,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Const Test Block
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _runConst
                            ? Colors.redAccent.withValues(alpha: 0.3)
                            : Colors.white12,
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "TEST CASE 2: Using const",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonPurple,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildCodeBlock(
                            "const time = DateTime.now();\nprint(time);",
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _runConst ? null : _compileConst,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.neonPurple,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text("Compile & Run 'const'"),
                          ),
                          const SizedBox(height: 12),
                          if (_runConst)
                            Text(
                              _constOutput,
                              style: GoogleFonts.firaCode(
                                color: Colors.redAccent,
                                fontSize: 13,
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

  Widget _buildCard(String keyword, String title, String desc, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardBg.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  keyword,
                  style: GoogleFonts.firaCode(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            desc,
            style: GoogleFonts.outfit(
              color: AppTheme.textSecondary,
              fontSize: 14,
              height: 1.4,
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
      ),
      child: Text(
        code,
        style: GoogleFonts.firaCode(fontSize: 13, color: Colors.white70),
      ),
    );
  }
}
