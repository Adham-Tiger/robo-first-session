import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide4MobileDevDef extends StatefulWidget {
  const Slide4MobileDevDef({super.key});

  @override
  State<Slide4MobileDevDef> createState() => _Slide4MobileDevDefState();
}

class _Slide4MobileDevDefState extends State<Slide4MobileDevDef> {
  int _selectedAspect = 0; // 0: UX, 1: Hardware, 2: Performance

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "What is Mobile App Development?",
      subtitle: "Introduction",
      child: Row(
        children: [
          // Left Side: Definitions
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Mobile Application Development is the process of creating software applications that run on mobile devices (smartphones & tablets).",
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        height: 1.6,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ).animate().fadeIn(duration: 500.ms),
                    const SizedBox(height: 30),
                    Text(
                      "Key Aspects (Select to preview in device):",
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildSelectorButton(
                      index: 0,
                      title: "User Experience (UX/UI)",
                      desc:
                          "Tailored for small touch screens, gesture controls, and high responsiveness.",
                      icon: Icons.touch_app,
                    ),
                    const SizedBox(height: 12),
                    _buildSelectorButton(
                      index: 1,
                      title: "Hardware Integration",
                      desc:
                          "Accessing camera, GPS, sensors, Bluetooth, and biometric scanners directly.",
                      icon: Icons.camera_alt,
                    ),
                    const SizedBox(height: 12),
                    _buildSelectorButton(
                      index: 2,
                      title: "Performance & Battery",
                      desc:
                          "Optimizing apps to run on limited memory, CPUs, and power resources.",
                      icon: Icons.battery_charging_full,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right Side: Interactive Device mockup
          Expanded(
            flex: 5,
            child: Center(
              child: Container(
                width: 250,
                height: 480,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: Colors.white24, width: 8),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.neonCyan.withValues(alpha: 0.15),
                      blurRadius: 30,
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Speaker bar
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        margin: const EdgeInsets.only(top: 8),
                        width: 60,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white30,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    // Screen Content
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          color: const Color(0xFF0F172A),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            child: _buildSimulatedAppUI(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectorButton({
    required int index,
    required String title,
    required String desc,
    required IconData icon,
  }) {
    final isSelected = _selectedAspect == index;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedAspect = index;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.neonCyan.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppTheme.neonCyan.withValues(alpha: 0.4)
                : Colors.white10,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: isSelected ? AppTheme.neonCyan : AppTheme.textSecondary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: isSelected
                          ? Colors.white70
                          : AppTheme.textSecondary.withValues(alpha: 0.7),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimulatedAppUI() {
    switch (_selectedAspect) {
      case 0:
        return Column(
          key: const ValueKey(0),
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              color: AppTheme.neonCyan.withValues(alpha: 0.1),
              child: Row(
                children: [
                  Expanded(
                    child: FittedBox(
                      child: Icon(
                        Icons.touch_app,
                        color: AppTheme.neonCyan,
                        size: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "UX Interactive App",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.gesture, size: 48, color: AppTheme.neonCyan),
                    const SizedBox(height: 16),
                    Text(
                      "Swipe & Tap gestures",
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Mobile apps respond instantly to physical gestures.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          color: Colors.white60,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      case 1:
        return Column(
          key: const ValueKey(1),
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              color: AppTheme.neonPurple.withValues(alpha: 0.1),
              child: Row(
                children: [
                  Icon(
                    Icons.settings_input_composite,
                    color: AppTheme.neonPurple,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Hardware Simulator",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.gps_fixed, size: 40, color: AppTheme.neonPurple),
                    const SizedBox(height: 12),
                    Text(
                      "GPS Coordinates",
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Lat: 30.0444, Lng: 31.2357",
                      style: GoogleFonts.firaCode(
                        color: AppTheme.neonPurple,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildHardwareSensorIcon(
                          Icons.camera_alt,
                          "Camera",
                          true,
                        ),
                        _buildHardwareSensorIcon(
                          Icons.fingerprint,
                          "Biometrics",
                          true,
                        ),
                        _buildHardwareSensorIcon(Icons.bluetooth, "BLE", false),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      case 2:
      default:
        return Column(
          key: const ValueKey(2),
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              color: AppTheme.neonOrange.withValues(alpha: 0.1),
              child: Row(
                children: [
                  Icon(Icons.bolt, color: AppTheme.neonOrange, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    "Performance Monitor",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.speed, size: 40, color: AppTheme.neonOrange),
                      const SizedBox(height: 8),
                      Text(
                        "App Framerate",
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "60 FPS (Stable)",
                        style: GoogleFonts.outfit(
                          color: Colors.greenAccent,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // CPU bar
                      _buildPerformanceMeter("CPU", 0.35, AppTheme.neonOrange),
                      const SizedBox(height: 8),
                      _buildPerformanceMeter("RAM", 0.62, AppTheme.neonPurple),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
    }
  }

  Widget _buildHardwareSensorIcon(IconData icon, String label, bool active) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: active
                ? AppTheme.neonPurple.withValues(alpha: 0.15)
                : Colors.white10,
            shape: BoxShape.circle,
            border: Border.all(
              color: active
                  ? AppTheme.neonPurple.withValues(alpha: 0.4)
                  : Colors.transparent,
            ),
          ),
          child: Icon(
            icon,
            size: 16,
            color: active ? AppTheme.neonPurple : Colors.white24,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.outfit(fontSize: 8, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildPerformanceMeter(String label, double value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.outfit(fontSize: 9, color: Colors.white70),
            ),
            Text(
              "${(value * 100).toInt()}%",
              style: GoogleFonts.firaCode(fontSize: 9, color: color),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: value,
            backgroundColor: Colors.white10,
            color: color,
            minHeight: 4,
          ),
        ),
      ],
    );
  }
}
