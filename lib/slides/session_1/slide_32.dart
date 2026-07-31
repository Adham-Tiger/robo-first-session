import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide32Inheritance extends StatefulWidget {
  const Slide32Inheritance({super.key});

  @override
  State<Slide32Inheritance> createState() => _Slide32InheritanceState();
}

class _Slide32InheritanceState extends State<Slide32Inheritance> {
  String _selectedClass = 'Dog'; // 'Animal', 'Dog', 'Cat'
  String _consoleOutput = 'Tap any method button below to test Inheritance method resolution!';

  void _callMethod(String methodName, String originClass, String resultText) {
    setState(() {
      _consoleOutput = 'Executing: $_selectedClass.$methodName()\nResolved in: $originClass\nResult: $resultText';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Inheritance",
      subtitle: "OOP Pillar #1: Code Reuse & Hierarchy",
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Panel: Concept & Class Hierarchy Explorer
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Concept explanation card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppTheme.neonPurple.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.account_tree, color: AppTheme.neonPurple, size: 22),
                              const SizedBox(width: 8),
                              Text(
                                "INHERITANCE (extends)",
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.neonPurple,
                                  fontSize: 14,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Child classes inherit all public fields & methods from the parent class, avoiding code duplication and establishing an 'is-a' relationship.",
                            style: GoogleFonts.outfit(color: AppTheme.textSecondary, fontSize: 13, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text(
                      "SELECT ACTIVE INSTANCE TO INSPECT:",
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.neonCyan,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Selector
                    Row(
                      children: [
                        _buildClassSelector('Animal', 'Parent Class'),
                        const SizedBox(width: 8),
                        _buildClassSelector('Dog', 'Extends Animal'),
                        const SizedBox(width: 8),
                        _buildClassSelector('Cat', 'Extends Animal'),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Interactive Method Invoker
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "AVAILABLE METHODS FOR '$_selectedClass':",
                            style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          const SizedBox(height: 12),

                          // Common inherited methods from Animal
                          _buildMethodTile(
                            methodName: "eat()",
                            badgeText: _selectedClass == 'Animal' ? "BASE METHOD" : "INHERITED from Animal",
                            badgeColor: AppTheme.neonCyan,
                            onTap: () => _callMethod("eat()", "Animal (Parent)", "Om nom nom... Eating food! 🍖"),
                          ),
                          const SizedBox(height: 8),
                          _buildMethodTile(
                            methodName: "sleep()",
                            badgeText: _selectedClass == 'Animal' ? "BASE METHOD" : "INHERITED from Animal",
                            badgeColor: AppTheme.neonCyan,
                            onTap: () => _callMethod("sleep()", "Animal (Parent)", "Zzz... Sleeping... 💤"),
                          ),

                          // Native methods for child classes
                          if (_selectedClass == 'Dog') ...[
                            const SizedBox(height: 8),
                            _buildMethodTile(
                              methodName: "bark()",
                              badgeText: "NATIVE to Dog",
                              badgeColor: AppTheme.neonOrange,
                              onTap: () => _callMethod("bark()", "Dog (Child)", "Woof Woof! 🐶"),
                            ),
                          ],
                          if (_selectedClass == 'Cat') ...[
                            const SizedBox(height: 8),
                            _buildMethodTile(
                              methodName: "meow()",
                              badgeText: "NATIVE to Cat",
                              badgeColor: AppTheme.neonOrange,
                              onTap: () => _callMethod("meow()", "Cat (Child)", "Meow Meow! 🐱"),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right Panel: Visual Hierarchy Tree & Dart Code
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // Visual Tree Diagram
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Column(
                    children: [
                      // Parent Node
                      _buildTreeNode('Animal (Parent)', 'methods: eat(), sleep()', _selectedClass == 'Animal', AppTheme.neonCyan),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(width: 2, height: 20, color: AppTheme.neonPurple),
                        ],
                      ),
                      Text("extends", style: GoogleFonts.firaCode(fontSize: 10, color: AppTheme.neonPurple)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Expanded(child: _buildTreeNode('Dog (Child)', 'adds bark()', _selectedClass == 'Dog', AppTheme.neonOrange)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildTreeNode('Cat (Child)', 'adds meow()', _selectedClass == 'Cat', AppTheme.neonOrange)),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Console output
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.neonPurple.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "EXECUTION TRACE CONSOLE:",
                          style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.neonPurple),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Text(
                              _consoleOutput,
                              style: GoogleFonts.firaCode(fontSize: 12, color: Colors.yellowAccent, height: 1.5),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassSelector(String className, String subtitle) {
    final isSel = _selectedClass == className;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedClass = className),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: isSel ? AppTheme.neonPurple.withValues(alpha: 0.2) : AppTheme.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isSel ? AppTheme.neonPurple : Colors.white10, width: 1.5),
          ),
          child: Column(
            children: [
              Text(
                className,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  color: isSel ? Colors.white : AppTheme.textSecondary,
                  fontSize: 13,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.outfit(fontSize: 10, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMethodTile({
    required String methodName,
    required String badgeText,
    required Color badgeColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.play_arrow, size: 16, color: Colors.white70),
                const SizedBox(width: 6),
                Text(
                  methodName,
                  style: GoogleFonts.firaCode(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: badgeColor.withValues(alpha: 0.4)),
              ),
              child: Text(
                badgeText,
                style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTreeNode(String title, String subtitle, bool isSelected, Color activeColor) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isSelected ? activeColor.withValues(alpha: 0.15) : AppTheme.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSelected ? activeColor : Colors.white10, width: isSelected ? 2 : 1),
        boxShadow: isSelected
            ? [BoxShadow(color: activeColor.withValues(alpha: 0.2), blurRadius: 10)]
            : [],
      ),
      child: Column(
        children: [
          Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 12, color: isSelected ? activeColor : Colors.white)),
          const SizedBox(height: 2),
          Text(subtitle, style: GoogleFonts.outfit(fontSize: 10, color: AppTheme.textSecondary)),
        ],
      ),
    );
  }
}
