import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide33Polymorphism extends StatelessWidget {
  const Slide33Polymorphism({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Polymorphism",
      subtitle: "OOP Pillar #2: Many Forms",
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
                  "Polymorphism allows objects of different classes to be treated as objects of a common parent class.",
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: AppTheme.textPrimary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "• Child classes can 'override' parent methods\n• Allows dynamic binding at runtime\n• Provides a single interface for different types",
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: AppTheme.textSecondary,
                    height: 1.6,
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
                  """class Shape {
  void draw() => print('Drawing shape');
}

class Circle extends Shape {
  @override
  void draw() => print('Drawing Circle');
}

class Square extends Shape {
  @override
  void draw() => print('Drawing Square');
}

void main() {
  List<Shape> shapes = [Circle(), Square()];
  
  for (var shape in shapes) {
    // Dynamic binding: calls the 
    // specific overriding method!
    shape.draw(); 
  }
}""",
                  style: GoogleFonts.firaCode(
                    fontSize: 14,
                    color: AppTheme.neonCyan,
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
