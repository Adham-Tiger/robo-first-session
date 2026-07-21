import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide34Abstraction extends StatelessWidget {
  const Slide34Abstraction({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Abstraction",
      subtitle: "OOP Pillar #3: Hiding Complexity",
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
                  "Abstraction hides the complex implementation details and only shows the essential features of an object.",
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: AppTheme.textPrimary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "• Achieved using 'abstract' classes\n• Defines a contract without providing the full implementation\n• Cannot be instantiated directly",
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
                  """// Abstract class acts as a template
abstract class PaymentProcessor {
  void processPayment(double amount);
}

class PayPalProcessor extends PaymentProcessor {
  @override
  void processPayment(double amount) {
    print('Processing \$\amount via PayPal');
  }
}

class StripeProcessor extends PaymentProcessor {
  @override
  void processPayment(double amount) {
    print('Processing \$\amount via Stripe');
  }
}""",
                  style: GoogleFonts.firaCode(
                    fontSize: 14,
                    color: AppTheme.neonOrange,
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
