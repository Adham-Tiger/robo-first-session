import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide5BeforeFlutter extends StatefulWidget {
  const Slide5BeforeFlutter({super.key});

  @override
  State<Slide5BeforeFlutter> createState() => _Slide5BeforeFlutterState();
}

class _Slide5BeforeFlutterState extends State<Slide5BeforeFlutter> {
  int _activeTab = 0; // 0: Native Development, 1: Cross-Platform

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Native vs. Cross-Platform",
      subtitle: "Development Approaches",
      child: Column(
        children: [
          // Custom Tab Switcher
          Container(
            width: 480,
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                _buildToggleTab(0, "Native Development", AppTheme.neonCyan),
                _buildToggleTab(
                  1,
                  "Cross-Platform (Flutter)",
                  AppTheme.neonPurple,
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Content Panels
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _activeTab == 0
                  ? _buildNativeContent()
                  : _buildCrossPlatformContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleTab(int index, String label, Color accentColor) {
    final isSelected = _activeTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _activeTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected
                ? accentColor.withValues(alpha: 0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
            border: Border.all(
              color: isSelected ? accentColor : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : AppTheme.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNativeContent() {
    return SingleChildScrollView(
      child: Row(
        key: const ValueKey("NativePanel"),
        children: [
          // Left Native Column: Android
          Expanded(
            child: _buildComparisonCard(
              title: "Android Native",
              language: "Kotlin / Java",
              ide: "Android Studio",
              color: Colors.greenAccent,
              bullets: [
                "Write code targeting the Android OS APIs specifically.",
                "Fully optimized and fast execution directly on JVM/ART.",
                "Requires separate codebases for iOS development.",
              ],
              icon: Icons.android,
            ),
          ),
          const SizedBox(width: 24),
          // Right Native Column: iOS
          Expanded(
            child: _buildComparisonCard(
              title: "iOS Native",
              language: "Swift / Objective-C",
              ide: "Xcode (Mac Only)",
              color: AppTheme.electricBlue,
              bullets: [
                "Build apps using Apple's official Cocoa Touch frameworks.",
                "High performance with direct metal graphic acceleration.",
                "Requires a separate macOS environment and developer license.",
              ],
              icon: Icons.phone_iphone,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCrossPlatformContent() {
    return SingleChildScrollView(
      child: Row(
        key: const ValueKey("CrossPlatformPanel"),
        children: [
          // Left Column: The Problem
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppTheme.cardBg.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.redAccent.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.warning,
                          color: Colors.redAccent,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        "The Old Challenge",
                        style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildBulletPoint(
                    "Separate Codebases: One for iOS and another for Android.",
                    Colors.redAccent,
                  ),
                  const SizedBox(height: 12),
                  _buildBulletPoint(
                    "Double Cost: Requires hiring two separate development teams.",
                    Colors.redAccent,
                  ),
                  const SizedBox(height: 12),
                  _buildBulletPoint(
                    "Slow Updates: Bug fixes must be implemented twice individually.",
                    Colors.redAccent,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 24),
          // Right Column: Flutter Solution
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppTheme.neonPurple.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.neonPurple.withValues(alpha: 0.3),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.neonPurple.withValues(alpha: 0.03),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.neonPurple.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.bolt,
                          color: AppTheme.neonPurple,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        "The Flutter Way",
                        style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildBulletPoint(
                    "Single Codebase: Build for Android, iOS, Web, & Desktop at once.",
                    AppTheme.neonGreen,
                  ),
                  const SizedBox(height: 12),
                  _buildBulletPoint(
                    "High Efficiency: Write once, deploy everywhere immediately.",
                    AppTheme.neonGreen,
                  ),
                  const SizedBox(height: 12),
                  _buildBulletPoint(
                    "Dart Engine: Compiles down directly to native ARM machine code.",
                    AppTheme.neonGreen,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonCard({
    required String title,
    required String language,
    required String ide,
    required Color color,
    required List<String> bullets,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 36),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "Language: $language",
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            "IDE: $ide",
            style: GoogleFonts.firaCode(fontSize: 11, color: color),
          ),
          const SizedBox(height: 16),
          Divider(color: Colors.white10),
          const SizedBox(height: 16),
          ...bullets.map(
            (b) => Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.check_circle_outline, color: color, size: 16),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      b,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                        height: 1.4,
                      ),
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

  Widget _buildBulletPoint(String text, Color iconColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.arrow_right_alt, color: iconColor, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: Colors.white,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
