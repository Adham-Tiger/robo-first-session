import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide15UserInput extends StatefulWidget {
  const Slide15UserInput({super.key});

  @override
  State<Slide15UserInput> createState() => _Slide15UserInputState();
}

class _Slide15UserInputState extends State<Slide15UserInput> {
  final TextEditingController _inputController = TextEditingController(
    text: "Shady",
  );
  final List<String> _consoleLogs = [];
  bool _isRunning = false;

  void _runSimulation() {
    if (_isRunning) return;
    setState(() {
      _isRunning = true;
      _consoleLogs.clear();
      _consoleLogs.add("⚙️ Initializing Dart VM service...");
      _consoleLogs.add("🤖 Running: main.dart\n");
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() {
        _consoleLogs.add("👉 Enter your name:");
      });

      Future.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        final name = _inputController.text.trim();
        setState(() {
          _consoleLogs.add("⌨️ [User Input Received]: \"$name\"");
          _consoleLogs.add("\n📥 Processing with: stdin.readLineSync()");
        });

        Future.delayed(const Duration(milliseconds: 1000), () {
          if (!mounted) return;
          setState(() {
            _consoleLogs.add("✨ Output:");
            _consoleLogs.add(
              "   Hello, $name! Welcome to RoboTech Flutter 26'! 🚀",
            );
            _consoleLogs.add("\n👾 Process finished with exit code 0");
            _isRunning = false;
          });
        });
      });
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Taking User Input",
      subtitle: "Dart Basics",
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Explanatory panel
          Expanded(
            flex: 4,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "How do we capture input from the user?",
                    style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonCyan,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "In command-line Dart applications, we use stdin.readLineSync() from the dart:io library.",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Code box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.firaCode(
                          fontSize: 14,
                          height: 1.5,
                          color: Colors.white,
                        ),
                        children: [
                          TextSpan(
                            text: "import ",
                            style: TextStyle(color: AppTheme.neonPurple),
                          ),
                          const TextSpan(text: "'dart:io';\n\n"),
                          TextSpan(
                            text: "void ",
                            style: TextStyle(color: AppTheme.neonPurple),
                          ),
                          const TextSpan(text: "main() {\n"),
                          const TextSpan(text: "  print("),
                          TextSpan(
                            text: "\"Enter your name:\"",
                            style: TextStyle(color: AppTheme.neonOrange),
                          ),
                          const TextSpan(text: ");\n"),
                          const TextSpan(
                            text: "  \n  // Reads a single line from console\n",
                          ),
                          TextSpan(
                            text: "  String? ",
                            style: TextStyle(color: AppTheme.neonCyan),
                          ),
                          const TextSpan(
                            text: "name = stdin.readLineSync();\n\n",
                          ),
                          const TextSpan(text: "  print("),
                          TextSpan(
                            text: "\"Hello \$name!\"",
                            style: TextStyle(color: AppTheme.neonOrange),
                          ),
                          const TextSpan(text: ");\n}"),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoPoint(
                    "💡 Returns a Nullable String (String?) because the stream might end without input.",
                  ),
                  _buildInfoPoint(
                    "💡 Requires importing the dart:io package at the top of your file.",
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 32),
          // Interactive Terminal Panel
          Expanded(
            flex: 5,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.neonCyan.withValues(alpha: 0.3),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.neonCyan.withValues(alpha: 0.1),
                    blurRadius: 15,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Terminal Header
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              width: 12,
                              height: 12,
                              decoration: const BoxDecoration(
                                color: Colors.amber,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              width: 12,
                              height: 12,
                              decoration: const BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "TERMINAL SIMULATOR",
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.textSecondary,
                            letterSpacing: 1,
                          ),
                        ),
                        Icon(Icons.computer, size: 16, color: Colors.grey),
                      ],
                    ),
                  ),
                  // Terminal body / Screen
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      child: ListView.builder(
                        itemCount: _consoleLogs.length,
                        itemBuilder: (context, index) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            _consoleLogs[index],
                            style: GoogleFonts.firaCode(
                              color: _consoleLogs[index].startsWith("✨")
                                  ? AppTheme.neonGreen
                                  : (_consoleLogs[index].startsWith("👉")
                                        ? AppTheme.neonCyan
                                        : Colors.white70),
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Console input controller
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFF111111),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(16),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _inputController,
                            enabled: !_isRunning,
                            style: GoogleFonts.firaCode(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              hintText: "Enter standard input here...",
                              hintStyle: GoogleFonts.firaCode(
                                color: Colors.white38,
                                fontSize: 13,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: Colors.white24),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: Colors.white24),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: AppTheme.neonCyan,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _isRunning ? null : _runSimulation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.neonCyan,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                          ),
                          child: Text(
                            "RUN",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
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

  Widget _buildInfoPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
