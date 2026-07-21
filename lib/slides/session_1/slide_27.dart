import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide27AsyncAwait extends StatefulWidget {
  const Slide27AsyncAwait({super.key});

  @override
  State<Slide27AsyncAwait> createState() => _Slide27AsyncAwaitState();
}

class _Slide27AsyncAwaitState extends State<Slide27AsyncAwait> {
  bool _isSyncRunning = false;
  bool _isAsyncRunning = false;
  double _asyncProgress = 0.0;
  final List<String> _consoleLogs = [];

  void _runSyncSimulation() {
    if (_isSyncRunning || _isAsyncRunning) return;
    setState(() {
      _isSyncRunning = true;
      _consoleLogs.clear();
      _consoleLogs.add("⚠️ Executing Synchronous Download...");
      _consoleLogs.add("❌ UI Thread locked! App is frozen and unresponsive.");
    });

    Future.delayed(const Duration(milliseconds: 2000), () {
      if (!mounted) return;
      setState(() {
        _consoleLogs.add("📥 Data fetched successfully (after 2 seconds).");
        _consoleLogs.add("✅ UI Thread released.");
        _isSyncRunning = false;
      });
    });
  }

  void _runAsyncSimulation() {
    if (_isSyncRunning || _isAsyncRunning) return;
    setState(() {
      _isAsyncRunning = true;
      _asyncProgress = 0.0;
      _consoleLogs.clear();
      _consoleLogs.add("🚀 Executing Asynchronous Download...");
      _consoleLogs.add("💡 Non-blocking Future triggered.");
      _consoleLogs.add("✅ UI Thread is 100% active and smooth.");
    });

    // Simulate progress updates
    const steps = 10;
    int currentStep = 0;

    void updateProgress() {
      Future.delayed(const Duration(milliseconds: 200), () {
        if (!mounted) return;
        currentStep++;
        setState(() {
          _asyncProgress = currentStep / steps;
          if (currentStep < steps) {
            updateProgress();
          } else {
            _consoleLogs.add(
              "📥 Future completed! Received: 'RoboTech Data' 🚀",
            );
            _isAsyncRunning = false;
          }
        });
      });
    }

    updateProgress();
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Asynchronous Programming",
      subtitle: "async, await & Future",
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: Explanations
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Why do we need Asynchronous code?",
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonCyan,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Frontend applications must stay responsive. Slow tasks like web requests or database queries cannot block the main thread.",
                    style: GoogleFonts.outfit(
                      color: AppTheme.textSecondary,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildKeywordCard(
                    "Future",
                    "Represents a value that will arrive later.",
                  ),
                  const SizedBox(height: 8),
                  _buildKeywordCard(
                    "async",
                    "Marks a function as asynchronous, returning a Future.",
                  ),
                  const SizedBox(height: 8),
                  _buildKeywordCard(
                    "await",
                    "Tells Dart: 'Wait here until the Future completes before executing the next line.'",
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 24),

          // Right: Sandbox Simulator
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Simulation controls
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: (_isSyncRunning || _isAsyncRunning)
                              ? null
                              : _runSyncSimulation,
                          icon: Icon(Icons.block, size: 16),
                          label: const Text("Run Synchronous"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: (_isSyncRunning || _isAsyncRunning)
                              ? null
                              : _runAsyncSimulation,
                          icon: Icon(Icons.flash_on, size: 16),
                          label: const Text("Run Asynchronous"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.neonGreen,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Visual Indicator
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "THREAD RESPONSIVENESS STATS:",
                          style: GoogleFonts.outfit(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Text(
                              "UI Frame Rate:",
                              style: GoogleFonts.outfit(fontSize: 13),
                            ),
                            const Spacer(),
                            Text(
                              _isSyncRunning
                                  ? "0 FPS (FROZEN!)"
                                  : "60 FPS (ACTIVE)",
                              style: GoogleFonts.firaCode(
                                color: _isSyncRunning
                                    ? Colors.redAccent
                                    : AppTheme.neonGreen,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: _isSyncRunning
                              ? 0.0
                              : (_isAsyncRunning ? _asyncProgress : 0.0),
                          color: AppTheme.neonGreen,
                          backgroundColor: Colors.white10,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Console Log
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "SIMULATED CONSOLE LOGS:",
                          style: GoogleFonts.outfit(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ListView.builder(
                          shrinkWrap: true,
                          itemCount: _consoleLogs.length,
                          itemBuilder: (context, index) {
                            final log = _consoleLogs[index];
                            Color logColor = Colors.white;
                            if (log.startsWith("❌") || log.startsWith("⚠️"))
                              logColor = Colors.redAccent;
                            if (log.startsWith("🚀") ||
                                log.contains("completed") ||
                                log.contains("success"))
                              logColor = AppTheme.neonGreen;
                            if (log.startsWith("💡"))
                              logColor = AppTheme.neonCyan;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(
                                log,
                                style: GoogleFonts.firaCode(
                                  color: logColor,
                                  fontSize: 13,
                                ),
                              ),
                            );
                          },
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

  Widget _buildKeywordCard(String keyword, String desc) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.cardBg.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppTheme.neonCyan.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              keyword,
              style: GoogleFonts.firaCode(
                color: AppTheme.neonCyan,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              desc,
              style: GoogleFonts.outfit(
                color: AppTheme.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
