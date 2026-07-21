import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide25NullSafety extends StatefulWidget {
  const Slide25NullSafety({super.key});

  @override
  State<Slide25NullSafety> createState() => _Slide25NullSafetyState();
}

class _Slide25NullSafetyState extends State<Slide25NullSafety> {
  bool _isUsernameNull = true;

  @override
  Widget build(BuildContext context) {
    final String? username = _isUsernameNull ? null : "Mostafa";

    // Operator evaluations
    final safeAccessResult = username?.toUpperCase() ?? "null";
    final defaultResult = username ?? "Guest";
    String forceResult = "";
    bool forceCrash = false;

    if (username == null) {
      forceResult = "💥 Crash! NullPointerException";
      forceCrash = true;
    } else {
      forceResult = username;
      forceCrash = false;
    }

    return SlideBase(
      title: "Null Safety Operators",
      subtitle: "Dart Basics",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "How do we handle variables that might be null?",
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.neonCyan,
                ),
              ),
              // State Switcher
              Row(
                children: [
                  Text(
                    "Variable value: ",
                    style: GoogleFonts.outfit(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text(
                      "username = null",
                      style: GoogleFonts.firaCode(
                        color: _isUsernameNull
                            ? Colors.black
                            : AppTheme.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    selected: _isUsernameNull,
                    selectedColor: AppTheme.neonPurple,
                    backgroundColor: AppTheme.cardBg,
                    onSelected: (val) {
                      if (val) setState(() => _isUsernameNull = true);
                    },
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text(
                      "username = \"Mostafa\"",
                      style: GoogleFonts.firaCode(
                        color: !_isUsernameNull
                            ? Colors.black
                            : AppTheme.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    selected: !_isUsernameNull,
                    selectedColor: AppTheme.neonCyan,
                    backgroundColor: AppTheme.cardBg,
                    onSelected: (val) {
                      if (val) setState(() => _isUsernameNull = false);
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Operator Cards
          Expanded(
            child: Row(
              children: [
                // 1. Safe Access
                Expanded(
                  child: _buildOperatorCard(
                    "Safe Access ( ?. )",
                    "Only accesses properties if not null; otherwise returns null without crashing.",
                    "username?.toUpperCase()",
                    safeAccessResult,
                    _isUsernameNull ? Colors.white60 : AppTheme.neonCyan,
                    false,
                  ),
                ),
                const SizedBox(width: 16),
                // 2. Default Value
                Expanded(
                  child: _buildOperatorCard(
                    "Default Value ( ?? )",
                    "Provides a backup fallback value if the expression evaluates to null.",
                    "username ?? \"Guest\"",
                    defaultResult,
                    AppTheme.neonOrange,
                    false,
                  ),
                ),
                const SizedBox(width: 16),
                // 3. Force Access
                Expanded(
                  child: _buildOperatorCard(
                    "Force Access ( ! )",
                    "Forces access to the non-nullable value. WARNING: Crashes if the value is null!",
                    "username!",
                    forceResult,
                    forceCrash ? Colors.redAccent : AppTheme.neonGreen,
                    forceCrash,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOperatorCard(
    String title,
    String desc,
    String code,
    String result,
    Color activeColor,
    bool isCrash,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardBg.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCrash
              ? Colors.redAccent.withValues(alpha: 0.4)
              : Colors.white10,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: activeColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              desc,
              style: GoogleFonts.outfit(
                color: AppTheme.textSecondary,
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            // Code Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                code,
                style: GoogleFonts.firaCode(
                  fontSize: 13,
                  color: Colors.white70,
                ),
              ),
            ),
            // const Spacer(),
            Divider(color: Colors.white10),
            const SizedBox(height: 8),
            Text(
              "LIVE RESULT:",
              style: GoogleFonts.outfit(color: Colors.grey, fontSize: 11),
            ),
            const SizedBox(height: 6),
            Text(
              result,
              style: GoogleFonts.firaCode(
                color: activeColor,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
