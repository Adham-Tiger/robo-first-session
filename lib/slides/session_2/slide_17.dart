import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS2_17ExceptionSimulator extends StatefulWidget {
  const SlideS2_17ExceptionSimulator({super.key});

  @override
  State<SlideS2_17ExceptionSimulator> createState() =>
      _SlideS2_17ExceptionSimulatorState();
}

class _SlideS2_17ExceptionSimulatorState extends State<SlideS2_17ExceptionSimulator> {
  final TextEditingController _inputController =
      TextEditingController(text: "abc");
  bool _enableTryCatch = true;
  String _consoleLog = "Click 'Execute Operation' to test runtime error handling.";
  bool _isCrashed = false;
  List<String> _executionSteps = [];

  void _executeCode() {
    final rawInput = _inputController.text.trim();
    setState(() {
      _executionSteps.clear();
      _isCrashed = false;
      _executionSteps.add("Entering execution block...");
    });

    if (!_enableTryCatch) {
      // Unshielded execution
      try {
        final val = double.parse(rawInput);
        setState(() {
          _executionSteps.add("Parsing input string: '$rawInput' -> $val");
          _executionSteps.add("Result: ${val * 2.5}");
          _consoleLog = "Operation succeeded: Output = ${val * 2.5}";
        });
      } catch (e) {
        setState(() {
          _isCrashed = true;
          _executionSteps.add("CRITICAL UNHANDLED EXCEPTION THROWN!");
          _executionSteps.add("FormatFormatException: Invalid double string '$rawInput'");
          _consoleLog =
              "APPLICATION CRASHED!\nUnhandled FormatException: '$rawInput' cannot be parsed as double.";
        });
      }
    } else {
      // Shielded try-catch-finally execution
      setState(() {
        _executionSteps.add("Executing inside try { ... } block");
      });

      try {
        final val = double.parse(rawInput);
        setState(() {
          _executionSteps.add("Parsed successfully -> Value: $val");
          _consoleLog = "Result: ${val * 2.5}";
        });
      } catch (e) {
        setState(() {
          _executionSteps.add("Caught Exception inside catch(e) block!");
          _executionSteps.add("Handled error: $e");
          _consoleLog =
              "HANDLED SAFELY (App didn't crash!):\nCaught FormatException: Invalid input string '$rawInput'. Displaying fallback error message to user.";
        });
      } finally {
        setState(() {
          _executionSteps.add("Executed finally { ... } cleanup block!");
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Interactive Simulator: Exception Handling",
      subtitle: "Observe App Crash vs Safe Exception Shielding",
      child: Row(
        children: [
          // Left: Inputs & Shield Configuration Controls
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
                          "Configure Runtime Operation",
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.neonCyan,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Input String Field
                        TextField(
                          controller: _inputController,
                          style: GoogleFonts.firaCode(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          decoration: InputDecoration(
                            labelText: "User Input String",
                            labelStyle: TextStyle(color: AppTheme.textSecondary),
                            hintText: "e.g. 42.5 or 'abc'",
                            filled: true,
                            fillColor: AppTheme.codeBg,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Quick fill buttons
                        Row(
                          children: [
                            OutlinedButton(
                              onPressed: () => setState(() => _inputController.text = "10.5"),
                              child: Text(
                                "Valid ('10.5')",
                                style: GoogleFonts.firaCode(
                                  fontSize: 11,
                                  color: AppTheme.neonGreen,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton(
                              onPressed: () => setState(() => _inputController.text = "abc"),
                              child: Text(
                                "Invalid ('abc')",
                                style: GoogleFonts.firaCode(
                                  fontSize: 11,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Try-Catch Toggle
                        SwitchListTile(
                          title: Text(
                            "Enable `try - catch - finally` Shield",
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonCyan,
                            ),
                          ),
                          subtitle: Text(
                            _enableTryCatch
                                ? "Catches exceptions gracefully without crashing"
                                : "No shield: Application will CRASH on invalid input!",
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          activeColor: AppTheme.neonCyan,
                          value: _enableTryCatch,
                          onChanged: (val) => setState(() => _enableTryCatch = val),
                          contentPadding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: 10),

                        // Execute button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _executeCode,
                            icon: const Icon(Icons.bolt_rounded),
                            label: Text(
                              "double.parse('${_inputController.text}')",
                              style: GoogleFonts.firaCode(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _enableTryCatch
                                  ? AppTheme.neonCyan
                                  : AppTheme.neonOrange,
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
                      border: Border.all(
                        color: _isCrashed ? Colors.redAccent : Colors.white12,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Execution Output Console:",
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _consoleLog,
                          style: GoogleFonts.firaCode(
                            fontSize: 12,
                            color: _isCrashed
                                ? Colors.redAccent
                                : Colors.lightGreenAccent,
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

          // Right: Runtime Execution Trace Visualizer
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.cardBg.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppTheme.neonPurple.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Runtime Call Trace",
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonPurple,
                    ),
                  ),
                  const Divider(color: Colors.white12),
                  Expanded(
                    child: _executionSteps.isEmpty
                        ? Center(
                            child: Text(
                              "Click 'double.parse()' on the left\nto simulate runtime exception trace!",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: _executionSteps.length,
                            itemBuilder: (context, idx) {
                              final step = _executionSteps[idx];
                              final isErrStep = step.contains("CRITICAL") ||
                                  step.contains("FormatException");
                              final isCatchStep = step.contains("Caught");
                              final isFinallyStep = step.contains("finally");

                              Color iconColor = AppTheme.neonCyan;
                              if (isErrStep) iconColor = Colors.redAccent;
                              if (isCatchStep) iconColor = Colors.amberAccent;
                              if (isFinallyStep) iconColor = AppTheme.neonGreen;

                              return Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppTheme.codeBg,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: iconColor.withValues(alpha: 0.5),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      isErrStep
                                          ? Icons.error_outline_rounded
                                          : isCatchStep
                                              ? Icons.security_rounded
                                              : isFinallyStep
                                                  ? Icons.check_circle_outline_rounded
                                                  : Icons.arrow_right_rounded,
                                      color: iconColor,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        step,
                                        style: GoogleFonts.firaCode(
                                          fontSize: 11,
                                          color: iconColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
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
}
