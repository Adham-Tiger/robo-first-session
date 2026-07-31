import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS2_07ConstructorLab extends StatefulWidget {
  const SlideS2_07ConstructorLab({super.key});

  @override
  State<SlideS2_07ConstructorLab> createState() =>
      _SlideS2_07ConstructorLabState();
}

class _SlideS2_07ConstructorLabState extends State<SlideS2_07ConstructorLab> {
  String _mode = 'parameterized'; // 'default' or 'parameterized'
  double _argX = 12.5;
  double _argY = 24.0;
  String _lastCreatedLog = "No constructor executed yet.";
  double? _activeX;
  double? _activeY;
  bool _isCreated = false;

  void _runConstructor() {
    setState(() {
      _isCreated = true;
      if (_mode == 'default') {
        _activeX = 0.0;
        _activeY = 0.0;
        _lastCreatedLog =
            "Executed Point() default constructor -> Object fields initialized to x=0.0, y=0.0";
      } else {
        _activeX = _argX;
        _activeY = _argY;
        _lastCreatedLog =
            "Executed Point($_argX, $_argY) parameterized constructor -> Object initialized with custom parameters!";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Interactive Simulator: Constructor Lab",
      subtitle: "Execute Default vs Parameterized Constructors",
      child: Row(
        children: [
          // Left: Interactive Controls & Code Preview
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
                          "Select Constructor Type",
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.neonCyan,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            ChoiceChip(
                              label: Text(
                                "Default Constructor Point()",
                                style: GoogleFonts.outfit(fontSize: 12),
                              ),
                              selected: _mode == 'default',
                              selectedColor: AppTheme.neonCyan,
                              onSelected: (val) {
                                if (val) setState(() => _mode = 'default');
                              },
                            ),
                            const SizedBox(width: 8),
                            ChoiceChip(
                              label: Text(
                                "Parameterized Point(x, y)",
                                style: GoogleFonts.outfit(fontSize: 12),
                              ),
                              selected: _mode == 'parameterized',
                              selectedColor: AppTheme.neonPurple,
                              onSelected: (val) {
                                if (val) setState(() => _mode = 'parameterized');
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        if (_mode == 'parameterized') ...[
                          Text(
                            "Set Parameters (x: ${_argX.toStringAsFixed(1)}, y: ${_argY.toStringAsFixed(1)})",
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          Slider(
                            value: _argX,
                            min: -50,
                            max: 50,
                            activeColor: AppTheme.neonCyan,
                            onChanged: (v) => setState(() => _argX = v),
                          ),
                          Slider(
                            value: _argY,
                            min: -50,
                            max: 50,
                            activeColor: AppTheme.neonPurple,
                            onChanged: (v) => setState(() => _argY = v),
                          ),
                        ],

                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _runConstructor,
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: Text(
                              _mode == 'default'
                                  ? "var p = Point();"
                                  : "var p = Point(${_argX.toStringAsFixed(1)}, ${_argY.toStringAsFixed(1)});",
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
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Console Output
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.codeBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Text(
                      _lastCreatedLog,
                      style: GoogleFonts.firaCode(
                        fontSize: 12,
                        color: Colors.lightGreenAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 20),

          // Right: Object State Visualizer Card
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
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Instantiated Object Memory Inspector",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonPurple,
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (!_isCreated)
                    Column(
                      children: [
                        Icon(
                          Icons.build_circle_outlined,
                          size: 64,
                          color: AppTheme.textSecondary.withValues(alpha: 0.4),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Click 'Run Constructor' to instantiate an object!",
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    )
                  else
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
                            color: AppTheme.neonCyan.withValues(alpha: 0.2),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Point Instance (0x7F2A)",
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
                              _buildFieldMetric("x", _activeX?.toStringAsFixed(1) ?? "0.0"),
                              _buildFieldMetric("y", _activeY?.toStringAsFixed(1) ?? "0.0"),
                            ],
                          ),
                        ],
                      ),
                    ).animate().scale(duration: 400.ms),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldMetric(String label, String value) {
    return Column(
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.outfit(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppTheme.neonCyan,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black45,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white12),
          ),
          child: Text(
            value,
            style: GoogleFonts.firaCode(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.greenAccent,
            ),
          ),
        ),
      ],
    );
  }
}
