import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide31ClassVsObject extends StatelessWidget {
  const Slide31ClassVsObject({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Class vs. Object",
      subtitle: "The Blueprint vs. The Reality",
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
                    "A Class is a blueprint or template for creating objects. It defines the properties (attributes) and methods (behaviors).",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      color: AppTheme.textPrimary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "An Object is an instance of a class. It represents a real-world entity with a state and behavior.",
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      color: AppTheme.textPrimary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.neonCyan.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Analogy:",
                          style: GoogleFonts.outfit(
                            color: AppTheme.neonCyan,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Class = Architectural blueprint of a house",
                          style: GoogleFonts.outfit(color: Colors.white70),
                        ),
                        Text(
                          "Object = The actual physical house built from the blueprint",
                          style: GoogleFonts.outfit(color: Colors.white70),
                        ),
                      ],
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
                  """// The Blueprint (Class)
class Car {
  String color;
  String model;
  
  Car(this.color, this.model);
  
  void drive() {
    print('\$model is driving!');
  }
}

void main() {
  // The Instances (Objects)
  Car myCar = Car('Red', 'Toyota');
  Car yourCar = Car('Blue', 'Honda');
  
  myCar.drive();
}""",
                  style: GoogleFonts.firaCode(
                    fontSize: 14,
                    color: AppTheme.neonGreen,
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
