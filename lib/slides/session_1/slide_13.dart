import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide13StringConcat extends StatefulWidget {
  const Slide13StringConcat({super.key});

  @override
  State<Slide13StringConcat> createState() => _Slide13StringConcatState();
}

class _Slide13StringConcatState extends State<Slide13StringConcat> {
  String _schoolName = "Diamond School";
  String _address = "New York 2140";
  int _activeTab = 0; // 0: Interpolation, 1: Concatenation
  bool _isRunning = false;
  String _output = '';

  void _runCode() {
    setState(() {
      _isRunning = true;
    });
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _isRunning = false;
        if (_activeTab == 0) {
          _output = "School name is $_schoolName and address is $_address";
        } else {
          // ignore: prefer_interpolation_to_compose_strings
          _output =
              "School name is " + _schoolName + " and address is " + _address;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Interpolation & Concatenation",
      subtitle: "Connecting Strings",
      child: Row(
        children: [
          // Left: Config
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
                      "Dart lets you merge variables into Strings in two ways. Try updating variables below:",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Text fields
                    Text(
                      "schoolName",
                      style: GoogleFonts.firaCode(
                        fontSize: 13,
                        color: AppTheme.neonCyan,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: TextEditingController(text: _schoolName)
                        ..selection = TextSelection.collapsed(
                          offset: _schoolName.length,
                        ),
                      style: GoogleFonts.outfit(fontSize: 14),
                      decoration: const InputDecoration(
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (v) => setState(() => _schoolName = v),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "address",
                      style: GoogleFonts.firaCode(
                        fontSize: 13,
                        color: AppTheme.neonPurple,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: TextEditingController(text: _address)
                        ..selection = TextSelection.collapsed(
                          offset: _address.length,
                        ),
                      style: GoogleFonts.outfit(fontSize: 14),
                      decoration: const InputDecoration(
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (v) => setState(() => _address = v),
                    ),

                    const SizedBox(height: 32),
                    // Tab switcher
                    Row(
                      children: [
                        _buildTabButton(0, "String Interpolation (\$)"),
                        const SizedBox(width: 12),
                        _buildTabButton(1, "Concatenation (+)"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right: Editor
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
                              "interpolation.dart",
                              style: GoogleFonts.outfit(
                                color: AppTheme.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: _activeTab == 0
                              ? RichText(
                                  key: const ValueKey("InterpolationCode"),
                                  text: TextSpan(
                                    style: GoogleFonts.firaCode(
                                      fontSize: 13,
                                      height: 1.6,
                                      color: Colors.white,
                                    ),
                                    children: [
                                      const TextSpan(
                                        text: "void ",
                                        style: TextStyle(
                                          color: Color(0xFFF43F5E),
                                        ),
                                      ),
                                      const TextSpan(text: "main() {\n"),
                                      const TextSpan(
                                        text: "  String schoolName = ",
                                      ),
                                      TextSpan(
                                        text: "\"$_schoolName\"",
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                      const TextSpan(
                                        text: ";\n  String address = ",
                                      ),
                                      TextSpan(
                                        text: "\"$_address\"",
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                      const TextSpan(
                                        text: ";\n\n  // Using interpolation\n",
                                      ),
                                      const TextSpan(text: "  print("),
                                      const TextSpan(
                                        text: "\"School name is ",
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                      TextSpan(
                                        text: "\$schoolName",
                                        style: TextStyle(
                                          color: AppTheme.neonCyan,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: " and address is ",
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                      TextSpan(
                                        text: "\$address",
                                        style: TextStyle(
                                          color: AppTheme.neonPurple,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: "\"",
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                      const TextSpan(text: ");\n}"),
                                    ],
                                  ),
                                )
                              : RichText(
                                  key: const ValueKey("ConcatCode"),
                                  text: TextSpan(
                                    style: GoogleFonts.firaCode(
                                      fontSize: 13,
                                      height: 1.6,
                                      color: Colors.white,
                                    ),
                                    children: [
                                      const TextSpan(
                                        text: "void ",
                                        style: TextStyle(
                                          color: Color(0xFFF43F5E),
                                        ),
                                      ),
                                      const TextSpan(text: "main() {\n"),
                                      const TextSpan(
                                        text: "  String schoolName = ",
                                      ),
                                      TextSpan(
                                        text: "\"$_schoolName\"",
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                      const TextSpan(
                                        text: ";\n  String address = ",
                                      ),
                                      TextSpan(
                                        text: "\"$_address\"",
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                      const TextSpan(
                                        text: ";\n\n  // Using concatenation\n",
                                      ),
                                      const TextSpan(text: "  print("),
                                      const TextSpan(
                                        text: "\"School name is \" + ",
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                      TextSpan(
                                        text: "schoolName",
                                        style: TextStyle(
                                          color: AppTheme.neonCyan,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const TextSpan(
                                        text: " + \" and address is \" + ",
                                        style: TextStyle(
                                          color: Color(0xFF34D399),
                                        ),
                                      ),
                                      TextSpan(
                                        text: "address",
                                        style: TextStyle(
                                          color: AppTheme.neonPurple,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const TextSpan(text: ");\n}"),
                                    ],
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),

                  // Run Button Row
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

                  // Console
                  Container(
                    width: double.infinity,
                    height: 100,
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
                          child: Text(
                            _isRunning ? "Running..." : _output,
                            style: GoogleFonts.firaCode(
                              fontSize: 13,
                              color: Colors.lightGreenAccent,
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

  Widget _buildTabButton(int index, String label) {
    final isSelected = _activeTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _activeTab = index;
            _output = ''; // Reset console
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.neonCyan.withValues(alpha: 0.1)
                : AppTheme.cardBg,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? AppTheme.neonCyan : Colors.white10,
              width: 1.5,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppTheme.neonCyan : AppTheme.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
