import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide7EverythingWidget extends StatefulWidget {
  const Slide7EverythingWidget({super.key});

  @override
  State<Slide7EverythingWidget> createState() => _Slide7EverythingWidgetState();
}

class _Slide7EverythingWidgetState extends State<Slide7EverythingWidget> {
  int _activeWidgetType = 0; // 0: Structural, 1: Stylistic, 2: Interactive

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Everything is a Widget",
      subtitle: "The Core Concept",
      child: Row(
        children: [
          // Left: Definition
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "In Flutter, the user interface is built entirely by combining widgets. From simple text to layout grids and page routes — everything is a widget.",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      height: 1.6,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "Explore widget categories:",
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildWidgetToggleCard(
                        0,
                        "Structural",
                        Icons.dashboard,
                        AppTheme.neonCyan,
                      ),
                      const SizedBox(width: 12),
                      _buildWidgetToggleCard(
                        1,
                        "Stylistic",
                        Icons.brush,
                        AppTheme.neonPurple,
                      ),
                      const SizedBox(width: 12),
                      _buildWidgetToggleCard(
                        2,
                        "Interactive",
                        Icons.touch_app,
                        AppTheme.neonOrange,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Right: Visual Sandbox
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppTheme.cardBg.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white10),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _buildInteractiveSandbox(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWidgetToggleCard(
    int index,
    String label,
    IconData icon,
    Color color,
  ) {
    final isSelected = _activeWidgetType == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeWidgetType = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? color.withValues(alpha: 0.12) : AppTheme.cardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? color : Colors.white10,
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? color : AppTheme.textSecondary,
                size: 24,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInteractiveSandbox() {
    switch (_activeWidgetType) {
      case 0:
        return Column(
          key: const ValueKey("StructuralSandbox"),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Layout Structure (Rows & Columns)",
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppTheme.neonCyan,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppTheme.neonPurple,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppTheme.neonOrange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Code representation:",
              style: GoogleFonts.outfit(
                fontSize: 12,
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
              child: Text(
                "Row(\n  children: [\n    Container(color: Cyan),\n    Container(color: Purple),\n    Container(color: Orange),\n  ],\n)",
                style: GoogleFonts.firaCode(
                  fontSize: 11,
                  color: Colors.yellowAccent,
                ),
              ),
            ),
          ],
        );
      case 1:
        return Column(
          key: const ValueKey("StylisticSandbox"),
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Stylistic Widgets (Decorations)",
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: 140,
              height: 70,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.neonPurple, AppTheme.neonCyan],
                ),
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.neonPurple.withValues(alpha: 0.5),
                    blurRadius: 15,
                  ),
                ],
              ),
              child: const Center(
                child: Icon(Icons.star, color: Colors.white, size: 28),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Styling code in Flutter:",
              style: GoogleFonts.outfit(
                fontSize: 12,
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
              child: Text(
                "BoxDecoration(\n  gradient: LinearGradient(...),\n  borderRadius: BorderRadius.circular(35),\n  boxShadow: [BoxShadow(...)],\n)",
                style: GoogleFonts.firaCode(
                  fontSize: 11,
                  color: Colors.yellowAccent,
                ),
              ),
            ),
          ],
        );
      case 2:
      default:
        return _InteractiveButtonSandbox(
          key: const ValueKey("InteractiveSandbox"),
        );
    }
  }
}

class _InteractiveButtonSandbox extends StatefulWidget {
  const _InteractiveButtonSandbox({super.key});

  @override
  State<_InteractiveButtonSandbox> createState() =>
      _InteractiveButtonSandboxState();
}

class _InteractiveButtonSandboxState extends State<_InteractiveButtonSandbox> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Interactive Widgets (Gestures)",
          style: GoogleFonts.outfit(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _counter++;
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.neonOrange,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
          child: Text(
            "TAP ME: $_counter",
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "Interactivity is handled by closures:",
          style: GoogleFonts.outfit(
            fontSize: 12,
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
          child: Text(
            "GestureDetector(\n  onTap: () => setState(() => counter++),\n  child: CustomButton(),\n)",
            style: GoogleFonts.firaCode(
              fontSize: 11,
              color: Colors.yellowAccent,
            ),
          ),
        ),
      ],
    );
  }
}
