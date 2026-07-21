import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide26Functions extends StatefulWidget {
  const Slide26Functions({super.key});

  @override
  State<Slide26Functions> createState() => _Slide26FunctionsState();
}

class _Slide26FunctionsState extends State<Slide26Functions> {
  // Inputs for parameters
  String _nameInput = "Shady";
  String _roleInput = "Default"; // Default (omit), Student, Instructor
  bool _provideAge = false;
  int _ageInput = 20;

  @override
  Widget build(BuildContext context) {
    // Generate code call and output
    String codeCall = "";
    String resultOutput = "";

    if (_roleInput == "Default") {
      if (_provideAge) {
        codeCall = "greet(\"$_nameInput\", age: $_ageInput);";
        resultOutput = "Hello $_nameInput, Role: Student, Age: $_ageInput";
      } else {
        codeCall = "greet(\"$_nameInput\");";
        resultOutput = "Hello $_nameInput, Role: Student, Age: Unknown";
      }
    } else {
      if (_provideAge) {
        codeCall =
            "greet(\"$_nameInput\", role: \"$_roleInput\", age: $_ageInput);";
        resultOutput = "Hello $_nameInput, Role: $_roleInput, Age: $_ageInput";
      } else {
        codeCall = "greet(\"$_nameInput\", role: \"$_roleInput\");";
        resultOutput = "Hello $_nameInput, Role: $_roleInput, Age: Unknown";
      }
    }

    return SlideBase(
      title: "Functions & Parameters",
      subtitle: "Dart Basics",
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left side: Signature theory
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Parameter Types in Dart",
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.neonCyan,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildSnippetCard(
                    "1. Optional Positional",
                    "void printMsg(String name, [String? title])",
                    "Wrapped in [ ] brackets",
                  ),
                  const SizedBox(height: 8),
                  _buildSnippetCard(
                    "2. Named Optional",
                    "void greet({String? role})",
                    "Wrapped in { } brackets. Called as greet(role: 'Admin')",
                  ),
                  const SizedBox(height: 8),
                  _buildSnippetCard(
                    "3. Named Required",
                    "void enter({required String id})",
                    "Uses the 'required' keyword inside curly brackets",
                  ),
                  const SizedBox(height: 8),
                  _buildSnippetCard(
                    "4. Named Default Value",
                    "void set({int limit = 10})",
                    "Provides initial value if omitted",
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 24),

          // Right side: Live playground
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Live function card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "FUNCTION DEFINITION:",
                          style: GoogleFonts.outfit(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "String greet(String name, {  String role = \"Student\",  int? age}) {\n  return \"Hello \$name, Role: \$role, Age: \${age ?? 'Unknown'}\";\n}",
                          style: GoogleFonts.firaCode(
                            fontSize: 13,
                            color: Colors.white70,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Sandbox inputs
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "CALL PARAMETERS:",
                          style: GoogleFonts.outfit(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Name input
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "name (positional):",
                                style: GoogleFonts.outfit(fontSize: 13),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: SizedBox(
                                height: 32,
                                child: TextField(
                                  style: GoogleFonts.outfit(fontSize: 13),
                                  decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (val) {
                                    setState(() {
                                      _nameInput = val.trim().isEmpty
                                          ? "Guest"
                                          : val.trim();
                                    });
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Role Selector
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "role (named default):",
                                style: GoogleFonts.outfit(fontSize: 13),
                              ),
                            ),
                            const SizedBox(width: 8),
                            DropdownButton<String>(
                              value: _roleInput,
                              dropdownColor: AppTheme.cardBg,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                color: AppTheme.textPrimary,
                              ),
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() {
                                    _roleInput = val;
                                  });
                                }
                              },
                              items: ["Default", "Student", "Instructor"]
                                  .map(
                                    (e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(e),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Age toggle + input
                        Row(
                          children: [
                            Checkbox(
                              value: _provideAge,
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() {
                                    _provideAge = val;
                                  });
                                }
                              },
                            ),
                            Text(
                              "Provide age (named optional):",
                              style: GoogleFonts.outfit(fontSize: 13),
                            ),
                            const Spacer(),
                            if (_provideAge)
                              SizedBox(
                                width: 60,
                                height: 32,
                                child: TextField(
                                  keyboardType: TextInputType.number,
                                  style: GoogleFonts.outfit(fontSize: 13),
                                  decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (val) {
                                    setState(() {
                                      _ageInput = int.tryParse(val) ?? 20;
                                    });
                                  },
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  // Live Execution Box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.neonCyan.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "👉 EXECUTION CALL:",
                          style: GoogleFonts.outfit(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          codeCall,
                          style: GoogleFonts.firaCode(
                            color: AppTheme.neonCyan,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "✨ RETURNED STRING:",
                          style: GoogleFonts.outfit(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "\"$resultOutput\"",
                          style: GoogleFonts.outfit(
                            color: AppTheme.neonGreen,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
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

  Widget _buildSnippetCard(String title, String signature, String desc) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.cardBg.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: AppTheme.textPrimary,
                ),
              ),
              Text(
                desc,
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            signature,
            style: GoogleFonts.firaCode(
              fontSize: 12,
              color: AppTheme.neonPurple,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
