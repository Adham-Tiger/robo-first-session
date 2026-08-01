import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class SlideS213bOOPPillars extends StatefulWidget {
  const SlideS213bOOPPillars({super.key});

  @override
  State<SlideS213bOOPPillars> createState() => _SlideS213bOOPPillarsState();
}

class _SlideS213bOOPPillarsState extends State<SlideS213bOOPPillars> {
  int _selectedIndex = 0; // 0: I, 1: P, 2: A, 3: E

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "The 4 Pillars of OOP",
      subtitle: "IPAE Principles",
      child: Row(
        children: [
          // Left Side: Selectors
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "The foundation of Object-Oriented Programming relies on four main pillars (IPAE):",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      height: 1.6,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ).animate().fadeIn(duration: 500.ms),
                  const SizedBox(height: 24),
                  _buildSelectorButton(
                    index: 0,
                    title: "Inheritance (I)",
                    desc: "الوراثة",
                    icon: Icons.account_tree,
                    color: AppTheme.neonCyan,
                  ),
                  const SizedBox(height: 12),
                  _buildSelectorButton(
                    index: 1,
                    title: "Polymorphism (P)",
                    desc: "تعدد الأشكال",
                    icon: Icons.style,
                    color: AppTheme.neonPurple,
                  ),
                  const SizedBox(height: 12),
                  _buildSelectorButton(
                    index: 2,
                    title: "Abstraction (A)",
                    desc: "التجريد",
                    icon: Icons.visibility_off,
                    color: AppTheme.neonOrange,
                  ),
                  const SizedBox(height: 12),
                  _buildSelectorButton(
                    index: 3,
                    title: "Encapsulation (E)",
                    desc: "الكبسلة",
                    icon: Icons.shield,
                    color: AppTheme.neonGreen,
                  ),
                ],
              ),
            ),
          ),

          // Right Side: Content display
          Expanded(
            flex: 6,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white10),
                boxShadow: [
                  BoxShadow(
                    color: _getColorForIndex(
                      _selectedIndex,
                    ).withValues(alpha: 0.1),
                    blurRadius: 30,
                  ),
                ],
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _buildContentPanel(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getColorForIndex(int index) {
    switch (index) {
      case 0:
        return AppTheme.neonCyan;
      case 1:
        return AppTheme.neonPurple;
      case 2:
        return AppTheme.neonOrange;
      case 3:
        return AppTheme.neonGreen;
      default:
        return Colors.white;
    }
  }

  Widget _buildSelectorButton({
    required int index,
    required String title,
    required String desc,
    required IconData icon,
    required Color color,
  }) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.15)
              : AppTheme.cardBg.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color.withValues(alpha: 0.5) : Colors.white10,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected ? color : Colors.white10,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.black : AppTheme.textSecondary,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : AppTheme.textSecondary,
                  ),
                ),
                Text(
                  desc,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    color: isSelected ? color : Colors.white54,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentPanel() {
    switch (_selectedIndex) {
      case 0:
        return _buildDetailView(
          key: const ValueKey(0),
          title: "Inheritance (for code reusability & Creating new classes from existing ones)",
          concept:
              "Allows a class to inherit properties and methods from another class. Promotes code reusability and establishes an IS-A relationship.",
          code: """class Animal {
  void breathe() => print("Breathing...");
}

// Dog inherits breathe() from Animal
class Dog extends Animal {
  void bark() => print("Woof!");
}""",
          color: AppTheme.neonCyan,
          icon: Icons.account_tree,
        );
      case 1:
        return _buildDetailView(
          key: const ValueKey(1),
          title: "Polymorphism (for multiple forms)",
          concept:
              "Allows objects of different classes to be treated as objects of a common superclass. Often achieved through Method Overriding.",
          code: """class Animal {
  void speak() => print("Animal sound");
}

class Cat extends Animal {
  @override
  void speak() => print("Meow!"); // Different form
}""",
          color: AppTheme.neonPurple,
          icon: Icons.style,
        );
      case 2:
        return _buildDetailView(
          key: const ValueKey(2),
          title: "Abstraction (for simplicity of code & Writing a Contract)",
          concept:
              "Hides the complex implementation details and exposes only the essential features. Uses abstract classes and interfaces.",
          code: """abstract class Shape {
  // Method without implementation
  void draw(); 
}

class Circle extends Shape {
  @override
  void draw() => print("Drawing a circle");
}""",
          color: AppTheme.neonOrange,
          icon: Icons.visibility_off,
        );
      case 3:
      default:
        return _buildDetailView(
          key: const ValueKey(3),
          title: "Encapsulation (for privacy & security of data)",
          concept:
              "Bundles data and methods that operate on that data within a single unit (class). Restricts direct access using private fields (_).",
          code: """class BankAccount {
  // Private variable
  double _balance = 0; 
  
  // Getter (controlled access)
  double get balance => _balance;
  
  void deposit(double amount) {
    if (amount > 0) _balance += amount;
  }
}""",
          color: AppTheme.neonGreen,
          icon: Icons.shield,
        );
    }
  }

  Widget _buildDetailView({
    required Key key,
    required String title,
    required String concept,
    required String code,
    required Color color,
    required IconData icon,
  }) {
    return SingleChildScrollView(
      child: Padding(
        key: key,
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(icon, size: 40, color: color),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              "Concept:",
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              concept,
              style: GoogleFonts.outfit(
                fontSize: 16,
                color: AppTheme.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              "Dart Example:",
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
                border: Border(left: BorderSide(color: color, width: 4)),
              ),
              child: Text(
                code,
                style: GoogleFonts.firaCode(
                  fontSize: 14,
                  color: Colors.white70,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
