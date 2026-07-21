import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide14StringMethods extends StatefulWidget {
  const Slide14StringMethods({super.key});

  @override
  State<Slide14StringMethods> createState() => _Slide14StringMethodsState();
}

class _Slide14StringMethodsState extends State<Slide14StringMethods> {
  String _inputVal = "Robotech Flutter Session 1";
  String _activeMethod = 'toUpperCase';
  String _result = 'ROBOTECH FLUTTER SESSION 1';
  String _codeSnippet = 'text.toUpperCase()';

  void _applyMethod(String method) {
    setState(() {
      _activeMethod = method;
      switch (method) {
        case 'toLowerCase':
          _result = _inputVal.toLowerCase();
          _codeSnippet = 'text.toLowerCase()';
          break;
        case 'toUpperCase':
          _result = _inputVal.toUpperCase();
          _codeSnippet = 'text.toUpperCase()';
          break;
        case 'split':
          _result = _inputVal.split(' ').toString();
          _codeSnippet = 'text.split(" ")';
          break;
        case 'substring':
          _result = _inputVal.length > 8
              ? _inputVal.substring(0, 8)
              : _inputVal;
          _codeSnippet = 'text.substring(0, 8)';
          break;
        case 'compareTo':
          _result = _inputVal.compareTo("Robotech").toString();
          _codeSnippet = 'text.compareTo("Robotech")';
          break;
        default:
          _result = _inputVal;
          _codeSnippet = 'text';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Essential String Methods",
      subtitle: "String Playground",
      child: Row(
        children: [
          // Left side settings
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
                      "Dart provides useful built-in methods to manipulate Strings. Edit the input text below:",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Text field
                    TextField(
                      controller: TextEditingController(text: _inputVal)
                        ..selection = TextSelection.collapsed(
                          offset: _inputVal.length,
                        ),
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: const InputDecoration(
                        labelText: "Input String (text)",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (v) {
                        setState(() {
                          _inputVal = v;
                        });
                        _applyMethod(_activeMethod);
                      },
                    ),

                    const SizedBox(height: 24),
                    Text(
                      "Tap a method to apply to the String:",
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Method Buttons
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _buildMethodButton("toLowerCase()", 'toLowerCase'),
                        _buildMethodButton("toUpperCase()", 'toUpperCase'),
                        _buildMethodButton("split(' ')", 'split'),
                        _buildMethodButton("substring(0, 8)", 'substring'),
                        _buildMethodButton(
                          "compareTo('Robotech')",
                          'compareTo',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right side playground output
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppTheme.cardBg.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white10),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "DART CODE EXECUTED:",
                      style: GoogleFonts.outfit(
                        color: AppTheme.neonCyan,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "String text = \"$_inputVal\";\nprint($_codeSnippet);",
                        style: GoogleFonts.firaCode(
                          fontSize: 13,
                          color: Colors.yellowAccent,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    Text(
                      "CONSOLE RESULT:",
                      style: GoogleFonts.outfit(
                        color: AppTheme.neonPurple,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Text(
                        _result,
                        style: GoogleFonts.firaCode(
                          fontSize: 15,
                          color: Colors.lightGreenAccent,
                          fontWeight: FontWeight.bold,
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

  Widget _buildMethodButton(String label, String methodValue) {
    final isSelected = _activeMethod == methodValue;
    return OutlinedButton(
      onPressed: () => _applyMethod(methodValue),
      style: OutlinedButton.styleFrom(
        foregroundColor: isSelected ? Colors.black : Colors.white,
        backgroundColor: isSelected ? AppTheme.neonCyan : Colors.transparent,
        side: BorderSide(
          color: isSelected ? AppTheme.neonCyan : Colors.white24,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        label,
        style: GoogleFonts.firaCode(
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
