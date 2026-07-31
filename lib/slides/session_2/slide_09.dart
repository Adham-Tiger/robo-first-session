import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS2_09NamedConstructorSimulator extends StatefulWidget {
  const SlideS2_09NamedConstructorSimulator({super.key});

  @override
  State<SlideS2_09NamedConstructorSimulator> createState() =>
      _SlideS2_09NamedConstructorSimulatorState();
}

class _SlideS2_09NamedConstructorSimulatorState
    extends State<SlideS2_09NamedConstructorSimulator> {
  // Standard Unnamed Constructor Point State (p1)
  double _x1 = 25.0;
  double _y1 = 30.0;

  // Named Constructor Point State (p2)
  String _selectedNamedConstructor = 'alongX';
  double _namedVal = -30.0;
  double _x2 = -30.0;
  double _y2 = 0.0;

  String _p1Code = "var p1 = Point(25.0, 30.0);";
  String _p2Code = "var p2 = Point.alongXAxis(-30.0);";

  void _updateNamedConstructor(String type) {
    setState(() {
      _selectedNamedConstructor = type;
      switch (type) {
        case 'origin':
          _x2 = 0.0;
          _y2 = 0.0;
          _p2Code = "var p2 = Point.origin();";
          break;
        case 'alongX':
          _x2 = _namedVal;
          _y2 = 0.0;
          _p2Code = "var p2 = Point.alongXAxis(${_namedVal.toStringAsFixed(1)});";
          break;
        case 'alongY':
          _x2 = 0.0;
          _y2 = _namedVal;
          _p2Code = "var p2 = Point.alongYAxis(${_namedVal.toStringAsFixed(1)});";
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Interactive Simulator: Standard vs. Named Constructors",
      subtitle: "Compare and manipulate dual Point instances in real time",
      child: Row(
        children: [
          // Left Column: Interactive Controls for Both Points
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- CARD 1: Standard Unnamed Constructor (p1) ---
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.neonCyan.withValues(alpha: 0.5), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.adjust_rounded, color: AppTheme.neonCyan, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              "1. Standard Constructor: Point(x, y)",
                              style: GoogleFonts.outfit(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.neonCyan,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Requires explicitly passing both coordinates:",
                          style: GoogleFonts.outfit(fontSize: 12, color: AppTheme.textSecondary),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("X1: ${_x1.toStringAsFixed(1)}", style: GoogleFonts.firaCode(fontSize: 11, color: Colors.white)),
                                  Slider(
                                    value: _x1,
                                    min: -50,
                                    max: 50,
                                    activeColor: AppTheme.neonCyan,
                                    onChanged: (v) {
                                      setState(() {
                                        _x1 = v;
                                        _p1Code = "var p1 = Point(${_x1.toStringAsFixed(1)}, ${_y1.toStringAsFixed(1)});";
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Y1: ${_y1.toStringAsFixed(1)}", style: GoogleFonts.firaCode(fontSize: 11, color: Colors.white)),
                                  Slider(
                                    value: _y1,
                                    min: -50,
                                    max: 50,
                                    activeColor: AppTheme.neonCyan,
                                    onChanged: (v) {
                                      setState(() {
                                        _y1 = v;
                                        _p1Code = "var p1 = Point(${_x1.toStringAsFixed(1)}, ${_y1.toStringAsFixed(1)});";
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // --- CARD 2: Named Constructor (p2) ---
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.neonPurple.withValues(alpha: 0.5), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.label_important_outline_rounded, color: AppTheme.neonPurple, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              "2. Named Constructor: Point.name(...)",
                              style: GoogleFonts.outfit(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.neonPurple,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildChoiceChip("Point.origin()", "origin", AppTheme.neonPurple),
                            _buildChoiceChip("Point.alongXAxis(val)", "alongX", AppTheme.neonGreen),
                            _buildChoiceChip("Point.alongYAxis(val)", "alongY", AppTheme.neonOrange),
                          ],
                        ),
                        if (_selectedNamedConstructor != 'origin') ...[
                          const SizedBox(height: 10),
                          Text(
                            "Value argument: ${_namedVal.toStringAsFixed(1)}",
                            style: GoogleFonts.firaCode(fontSize: 11, color: Colors.white),
                          ),
                          Slider(
                            value: _namedVal,
                            min: -50,
                            max: 50,
                            activeColor: AppTheme.neonPurple,
                            onChanged: (v) {
                              setState(() {
                                _namedVal = v;
                                _updateNamedConstructor(_selectedNamedConstructor);
                              });
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Statements Display Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.codeBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Statements Executed:",
                          style: GoogleFonts.outfit(fontSize: 11, color: AppTheme.textSecondary, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(_p1Code, style: GoogleFonts.firaCode(fontSize: 12, color: AppTheme.neonCyan)),
                        const SizedBox(height: 2),
                        Text(_p2Code, style: GoogleFonts.firaCode(fontSize: 12, color: AppTheme.neonPurple)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 20),

          // Right Column: Dual-Point 2D Coordinate Graph Inspector
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.cardBg.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.neonCyan.withValues(alpha: 0.3)),
              ),
              child: Column(
                children: [
                  Text(
                    "2D Coordinate Memory Graph",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonCyan,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: Center(
                      child: Container(
                        width: 250,
                        height: 250,
                        decoration: BoxDecoration(
                          color: AppTheme.codeBg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Stack(
                          children: [
                            // X-axis
                            Positioned(
                              top: 125,
                              left: 0,
                              right: 0,
                              child: Container(height: 1, color: Colors.white30),
                            ),
                            // Y-axis
                            Positioned(
                              left: 125,
                              top: 0,
                              bottom: 0,
                              child: Container(width: 1, color: Colors.white30),
                            ),

                            // Point 1 Marker (Standard - Cyan)
                            AnimatedPositioned(
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOutCubic,
                              left: (125 + (_x1 * 2.1)).clamp(10, 230).toDouble(),
                              top: (125 - (_y1 * 2.1)).clamp(10, 230).toDouble(),
                              child: Tooltip(
                                message: "p1 (Standard)",
                                child: Container(
                                  width: 18,
                                  height: 18,
                                  decoration: BoxDecoration(
                                    color: AppTheme.neonCyan,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(color: AppTheme.neonCyan, blurRadius: 10, spreadRadius: 2),
                                    ],
                                  ),
                                  child: const Center(
                                    child: Text("1", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
                                  ),
                                ),
                              ),
                            ),

                            // Point 2 Marker (Named - Purple)
                            AnimatedPositioned(
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOutCubic,
                              left: (125 + (_x2 * 2.1)).clamp(10, 230).toDouble(),
                              top: (125 - (_y2 * 2.1)).clamp(10, 230).toDouble(),
                              child: Tooltip(
                                message: "p2 (Named)",
                                child: Container(
                                  width: 18,
                                  height: 18,
                                  decoration: BoxDecoration(
                                    color: AppTheme.neonPurple,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(color: AppTheme.neonPurple, blurRadius: 10, spreadRadius: 2),
                                    ],
                                  ),
                                  child: const Center(
                                    child: Text("2", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        children: [
                          Container(width: 10, height: 10, decoration: BoxDecoration(color: AppTheme.neonCyan, shape: BoxShape.circle)),
                          const SizedBox(width: 6),
                          Text("p1: (${_x1.toStringAsFixed(1)}, ${_y1.toStringAsFixed(1)})", style: GoogleFonts.firaCode(fontSize: 12, color: AppTheme.neonCyan)),
                        ],
                      ),
                      Row(
                        children: [
                          Container(width: 10, height: 10, decoration: BoxDecoration(color: AppTheme.neonPurple, shape: BoxShape.circle)),
                          const SizedBox(width: 6),
                          Text("p2: (${_x2.toStringAsFixed(1)}, ${_y2.toStringAsFixed(1)})", style: GoogleFonts.firaCode(fontSize: 12, color: AppTheme.neonPurple)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChoiceChip(String label, String value, Color color) {
    final isSelected = _selectedNamedConstructor == value;
    return ChoiceChip(
      label: Text(label, style: GoogleFonts.firaCode(fontSize: 11, color: isSelected ? Colors.black : Colors.white)),
      selected: isSelected,
      selectedColor: color,
      backgroundColor: AppTheme.codeBg,
      onSelected: (selected) {
        if (selected) {
          _updateNamedConstructor(value);
        }
      },
    );
  }
}
