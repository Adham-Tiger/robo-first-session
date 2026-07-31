import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS2_15CastingSimulator extends StatefulWidget {
  const SlideS2_15CastingSimulator({super.key});

  @override
  State<SlideS2_15CastingSimulator> createState() =>
      _SlideS2_15CastingSimulatorState();
}

class _SlideS2_15CastingSimulatorState extends State<SlideS2_15CastingSimulator> {
  String _activeObjectType = 'Dog'; // 'Dog' or 'Cat'
  String _castAttempt = 'none';
  String _log = "Reference: Animal animal = Dog(); [Upcasting]";
  bool _isError = false;

  void _testCast(String targetType) {
    setState(() {
      _castAttempt = targetType;
      if (_activeObjectType == targetType) {
        _isError = false;
        _log =
            "SUCCESS: `animal as $targetType` passed!\nInstance confirmed as $targetType. Unlocked method: ${targetType == 'Dog' ? 'bark()' : 'meow()'}.";
      } else {
        _isError = true;
        _log =
            "RUNTIME ERROR (TypeError):\n`animal as $targetType` failed! Expected instance of $targetType, but actual heap object is $_activeObjectType.";
      }
    });
  }

  void _testSafeCheck() {
    setState(() {
      _isError = false;
      _log =
          "SAFE CHECK: `if (animal is Dog)` evaluated to ${_activeObjectType == 'Dog'}.\nPrevented runtime error using `is` operator check before casting!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Interactive Simulator: Type Casting Inspector",
      subtitle: "Test Safe Upcasting vs Risky Downcasting (`as` & `is`)",
      child: Row(
        children: [
          // Left: Upcasting Allocation Controls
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
                          "Step 1: Upcasting Instantiation",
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
                                "Animal animal = Dog();",
                                style: GoogleFonts.firaCode(fontSize: 12),
                              ),
                              selected: _activeObjectType == 'Dog',
                              selectedColor: AppTheme.neonCyan,
                              onSelected: (val) {
                                if (val) {
                                  setState(() {
                                    _activeObjectType = 'Dog';
                                    _log = "Upcasted: Animal animal = Dog();";
                                    _isError = false;
                                  });
                                }
                              },
                            ),
                            const SizedBox(width: 8),
                            ChoiceChip(
                              label: Text(
                                "Animal animal = Cat();",
                                style: GoogleFonts.firaCode(fontSize: 12),
                              ),
                              selected: _activeObjectType == 'Cat',
                              selectedColor: AppTheme.neonPurple,
                              onSelected: (val) {
                                if (val) {
                                  setState(() {
                                    _activeObjectType = 'Cat';
                                    _log = "Upcasted: Animal animal = Cat();";
                                    _isError = false;
                                  });
                                }
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        Text(
                          "Step 2: Test Downcasting (`as`)",
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.neonOrange,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => _testCast('Dog'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.neonCyan,
                                  foregroundColor: Colors.black,
                                ),
                                child: Text(
                                  "animal as Dog",
                                  style: GoogleFonts.firaCode(fontSize: 12),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => _testCast('Cat'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.neonPurple,
                                  foregroundColor: Colors.white,
                                ),
                                child: Text(
                                  "animal as Cat",
                                  style: GoogleFonts.firaCode(fontSize: 12),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Safe check button
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: _testSafeCheck,
                            icon: const Icon(Icons.shield_rounded),
                            label: Text(
                              "Safe Check: if (animal is Dog)",
                              style: GoogleFonts.firaCode(
                                fontSize: 13,
                                color: AppTheme.neonGreen,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: AppTheme.neonGreen),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Console Result
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.codeBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _isError ? Colors.redAccent : Colors.white12,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Cast Result Output:",
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _log,
                          style: GoogleFonts.firaCode(
                            fontSize: 12,
                            color: _isError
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

          // Right: Visual Object Type & Access Card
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
                    "Polymorphic Animal Reference Inspector",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonPurple,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppTheme.codeBg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _isError ? Colors.redAccent : AppTheme.neonCyan,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (_isError
                                  ? Colors.redAccent
                                  : AppTheme.neonCyan)
                              .withValues(alpha: 0.25),
                          blurRadius: 16,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Icon(
                          _activeObjectType == 'Dog'
                              ? Icons.pets_rounded
                              : Icons.cruelty_free_rounded,
                          size: 56,
                          color: AppTheme.neonCyan,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Actual Heap Object: $_activeObjectType",
                          style: GoogleFonts.firaCode(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.amberAccent,
                          ),
                        ),
                        const Divider(color: Colors.white24, height: 24),
                        Text(
                          _isError
                              ? "CRASH: Cannot cast $_activeObjectType to $_castAttempt!"
                              : "Variable Reference Type: Animal",
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: _isError
                                ? Colors.redAccent
                                : AppTheme.textPrimary,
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
}
