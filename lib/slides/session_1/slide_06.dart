import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide6FlutterShift extends StatefulWidget {
  const Slide6FlutterShift({super.key});

  @override
  State<Slide6FlutterShift> createState() => _Slide6FlutterShiftState();
}

class _Slide6FlutterShiftState extends State<Slide6FlutterShift> {
  bool _showComparison = false;

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "The Flutter Paradigm Shift",
      subtitle: "How Flutter Works",
      action: ElevatedButton.icon(
        onPressed: () {
          setState(() {
            _showComparison = !_showComparison;
          });
        },
        icon: Icon(_showComparison ? Icons.visibility_off : Icons.compare),
        label: Text(
          _showComparison ? "Hide Comparison" : "Compare Architectures",
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.neonCyan,
          foregroundColor: Colors.black,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Unlike OEM bridges (React Native), Flutter bypasses OEM widgets and draws everything directly on its own Skia/Impeller canvas.",
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: !_showComparison
                  ? _buildFlutterVisualizer()
                  : Row(
                      key: const ValueKey("ComparisonLayout"),
                      children: [
                        Expanded(child: _buildTraditionalVisualizer()),
                        const SizedBox(width: 20),
                        Expanded(child: _buildFlutterVisualizer()),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTraditionalVisualizer() {
    return Container(
      key: const ValueKey("TraditionalVisualizer"),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Traditional Cross-Platform",
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white30,
            ),
          ),
          const SizedBox(height: 20),
          _buildBox("JavaScript Code", AppTheme.neonPurple),
          Icon(Icons.arrow_downward, color: Colors.white30, size: 24),
          _buildBox(
            "OEM Bridge / JS Bridge\n(Slow communication bottleneck)",
            Colors.redAccent,
          ),
          Icon(Icons.arrow_downward, color: Colors.white30, size: 24),
          _buildBox(
            "Native OEM Widgets\n(Platform dependent look)",
            AppTheme.neonCyan,
          ),
        ],
      ),
    );
  }

  Widget _buildFlutterVisualizer() {
    return Container(
      key: const ValueKey("FlutterVisualizer"),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.neonCyan.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.neonCyan.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.neonCyan.withValues(alpha: 0.02),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Flutter Engine Rendering Architecture",
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.neonCyan,
            ),
          ),
          const SizedBox(height: 20),
          _buildBox(
            "Dart App Code\n(Compiled directly to ARM)",
            AppTheme.neonPurple,
          ),
          Icon(Icons.arrow_downward, color: AppTheme.neonCyan, size: 24),
          _buildBox(
            "Skia / Impeller Graphic Engine\n(Draws pixels directly)",
            AppTheme.neonOrange,
          ),
          Icon(Icons.arrow_downward, color: AppTheme.neonCyan, size: 24),
          _buildBox(
            "OpenGL / Vulkan GPU Canvas\n(Ultra smooth 60 - 120 FPS)",
            AppTheme.neonCyan,
          ),
        ],
      ),
    );
  }

  Widget _buildBox(String label, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 1.5),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.1), blurRadius: 10),
        ],
      ),
      child: Center(
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}
