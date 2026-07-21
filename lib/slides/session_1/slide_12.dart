import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide12Variables extends StatefulWidget {
  const Slide12Variables({super.key});

  @override
  State<Slide12Variables> createState() => _Slide12VariablesState();
}

class _Slide12VariablesState extends State<Slide12Variables> {
  // Configurable states
  String _name = "Shady";
  double _age = 20.0;
  double _height = 180.52;
  bool _isMarried = false;

  String _hoveredVar = '';

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Declaring Variables",
      subtitle: "Variables & Memory Slots",
      child: Row(
        children: [
          // Left side: Code and variables inputs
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
                      "Variables reserve spaces in memory. Adjust values below to watch them update in their respective memory slots:",
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Inputs
                    _buildInputRow(
                      "String name",
                      TextField(
                        controller: TextEditingController(text: _name)
                          ..selection = TextSelection.collapsed(
                            offset: _name.length,
                          ),
                        style: GoogleFonts.outfit(fontSize: 14),
                        decoration: const InputDecoration(
                          isDense: true,
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (v) => setState(() => _name = v),
                      ),
                      'name',
                    ),
                    const SizedBox(height: 12),
                    _buildInputRow(
                      "int age",
                      Row(
                        children: [
                          Text(
                            "${_age.toInt()}",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Expanded(
                            child: Slider(
                              min: 1,
                              max: 100,
                              activeColor: AppTheme.neonPurple,
                              value: _age,
                              onChanged: (v) => setState(() => _age = v),
                            ),
                          ),
                        ],
                      ),
                      'age',
                    ),
                    const SizedBox(height: 12),
                    _buildInputRow(
                      "double height",
                      Row(
                        children: [
                          Text(
                            _height.toStringAsFixed(2),
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Expanded(
                            child: Slider(
                              min: 100.0,
                              max: 220.0,
                              activeColor: AppTheme.neonOrange,
                              value: _height,
                              onChanged: (v) => setState(() => _height = v),
                            ),
                          ),
                        ],
                      ),
                      'height',
                    ),
                    const SizedBox(height: 12),
                    _buildInputRow(
                      "bool isMarried",
                      Row(
                        children: [
                          Text(
                            _isMarried ? "true" : "false",
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Switch(
                            activeThumbColor: AppTheme.neonGreen,
                            value: _isMarried,
                            onChanged: (v) => setState(() => _isMarried = v),
                          ),
                        ],
                      ),
                      'isMarried',
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right side: Visual memory cells representation
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.cardBg.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Virtual RAM Memory Slots",
                      style: GoogleFonts.outfit(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Memory cell blocks
                    _buildMemoryCell(
                      "0x00FF10",
                      "name",
                      "\"$_name\"",
                      AppTheme.neonCyan,
                    ),
                    const SizedBox(height: 12),
                    _buildMemoryCell(
                      "0x00FF14",
                      "age",
                      "${_age.toInt()}",
                      AppTheme.neonPurple,
                    ),
                    const SizedBox(height: 12),
                    _buildMemoryCell(
                      "0x00FF18",
                      "height",
                      _height.toStringAsFixed(2),
                      AppTheme.neonOrange,
                    ),
                    const SizedBox(height: 12),
                    _buildMemoryCell(
                      "0x00FF22",
                      "isMarried",
                      "$_isMarried",
                      AppTheme.neonGreen,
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

  Widget _buildInputRow(String label, Widget inputControl, String varName) {
    final isTargeted = _hoveredVar == varName;
    return MouseRegion(
      onEnter: (_) => setState(() => _hoveredVar = varName),
      onExit: (_) => setState(() => _hoveredVar = ''),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isTargeted
              ? Colors.white.withValues(alpha: 0.03)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isTargeted ? Colors.white24 : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 4,
              child: Text(
                label,
                style: GoogleFonts.firaCode(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isTargeted
                      ? AppTheme.textPrimary
                      : AppTheme.textSecondary,
                ),
              ),
            ),
            Expanded(flex: 6, child: inputControl),
          ],
        ),
      ),
    );
  }

  Widget _buildMemoryCell(
    String address,
    String name,
    String value,
    Color color,
  ) {
    final isTargeted = _hoveredVar == name;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isTargeted
            ? color.withValues(alpha: 0.15)
            : AppTheme.darkBgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isTargeted ? color : Colors.white10,
          width: 1.5,
        ),
        boxShadow: isTargeted
            ? [BoxShadow(color: color.withValues(alpha: 0.2), blurRadius: 10)]
            : [],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                address,
                style: GoogleFonts.firaCode(
                  color: Colors.white24,
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 16),
              Container(width: 3, height: 16, color: color),
              const SizedBox(width: 16),
              Text(
                name,
                style: GoogleFonts.firaCode(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: color,
                ),
              ),
            ],
          ),
          Text(
            value,
            style: GoogleFonts.firaCode(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
