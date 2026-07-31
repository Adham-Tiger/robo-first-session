import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS2_13MethodInvocationSimulator extends StatefulWidget {
  const SlideS2_13MethodInvocationSimulator({super.key});

  @override
  State<SlideS2_13MethodInvocationSimulator> createState() =>
      _SlideS2_13MethodInvocationSimulatorState();
}

class _SlideS2_13MethodInvocationSimulatorState
    extends State<SlideS2_13MethodInvocationSimulator> {
  double _px = 8.0;
  double _py = 15.0;
  final double _moveX = 2.0;
  final double _moveY = 5.0;
  final double _scaleFactor = 2.0;

  final List<String> _callLogs = [
    "Point2d p = Point2d(8.0, 15.0); // Object created",
  ];

  void _convertToOrigin() {
    setState(() {
      _px = 0.0;
      _py = 0.0;
      _callLogs.insert(0, "p.convertToOrigin() -> Mutated state to (0.0, 0.0)");
    });
  }

  void _moveBy() {
    setState(() {
      _px += _moveX;
      _py += _moveY;
      _callLogs.insert(
        0,
        "p.moveBy($_moveX, $_moveY) -> Mutated state to (${_px.toStringAsFixed(1)}, ${_py.toStringAsFixed(1)})",
      );
    });
  }

  void _scale() {
    setState(() {
      _px *= _scaleFactor;
      _py *= _scaleFactor;
      _callLogs.insert(
        0,
        "p.scale($_scaleFactor) -> Mutated state to (${_px.toStringAsFixed(1)}, ${_py.toStringAsFixed(1)})",
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Interactive Simulator: Method Execution",
      subtitle: "Mutate Object Fields via Concrete Methods",
      child: Row(
        children: [
          // Left: Available Methods & Controls
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppTheme.neonCyan.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Invoke Instance Methods",
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.neonCyan,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Method 1: convertToOrigin()
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _convertToOrigin,
                            icon: const Icon(Icons.exposure_zero_rounded),
                            label: Text(
                              "p.convertToOrigin()",
                              style: GoogleFonts.firaCode(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.neonCyan,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Method 2: moveBy(dx, dy)
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _moveBy,
                                icon: const Icon(Icons.open_with_rounded),
                                label: Text(
                                  "p.moveBy($_moveX, $_moveY)",
                                  style: GoogleFonts.firaCode(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.neonPurple,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Method 3: scale(factor)
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _scale,
                                icon: const Icon(Icons.aspect_ratio_rounded),
                                label: Text(
                                  "p.scale($_scaleFactor)",
                                  style: GoogleFonts.firaCode(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.neonGreen,
                                  foregroundColor: Colors.black,
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Call Stack History Log
                  Container(
                    width: double.infinity,
                    height: 130,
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
                          "Method Call Stack History:",
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _callLogs.length,
                            itemBuilder: (context, idx) => Text(
                              _callLogs[idx],
                              style: GoogleFonts.firaCode(
                                fontSize: 11,
                                color: idx == 0
                                    ? Colors.lightGreenAccent
                                    : AppTheme.textSecondary,
                              ),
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
          const SizedBox(width: 20),

          // Right: Object Coordinates & Heap Inspector Card
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.cardBg.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.neonPurple.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Point2d Instance Memory Inspector",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonPurple,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppTheme.codeBg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.neonCyan,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.neonCyan.withValues(alpha: 0.25),
                          blurRadius: 16,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Point2d Object (0x33B1)",
                          style: GoogleFonts.firaCode(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.amberAccent,
                          ),
                        ),
                        const Divider(color: Colors.white24, height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildFieldBox("field x", _px.toStringAsFixed(1)),
                            _buildFieldBox("field y", _py.toStringAsFixed(1)),
                          ],
                        ),
                      ],
                    ),
                  ).animate(key: ValueKey("$_px-$_py")).scale(duration: 300.ms),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldBox(String label, String value) {
    return Column(
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.outfit(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppTheme.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black45,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppTheme.neonCyan.withValues(alpha: 0.5)),
          ),
          child: Text(
            value,
            style: GoogleFonts.firaCode(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.neonCyan,
            ),
          ),
        ),
      ],
    );
  }
}
