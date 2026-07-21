import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide32Inheritance extends StatelessWidget {
  const Slide32Inheritance({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Inheritance",
      subtitle: "OOP Pillar #1: Code Reuse",
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Inheritance allows a new class (child) to inherit properties and methods from an existing class (parent).",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      color: AppTheme.textPrimary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "• Promotes code reusability\n• Establishes an 'is-a' relationship\n• Uses the 'extends' keyword in Dart",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      color: AppTheme.textSecondary,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.neonPurple.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      "Example: A 'Dog' extends 'Animal'. It gets all 'Animal' features but can also have its own unique 'Dog' features like barking.",
                      style: GoogleFonts.outfit(
                        color: Colors.white70,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 32),
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: SingleChildScrollView(
                child: Text(
                  """
class Animal {
  void eat() {
    print('Eating...');
  }
}

// Dog inherits from Animal
class Dog extends Animal {
  void bark() {
    print('Woof!');
  }
}

void main() {
  Dog myDog = Dog();
  myDog.eat();  // Inherited method
  myDog.bark(); // Its own method
}""",
                  style: GoogleFonts.firaCode(
                    fontSize: 14,
                    color: AppTheme.neonPurple,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
