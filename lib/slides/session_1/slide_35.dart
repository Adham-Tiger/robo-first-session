import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide35Encapsulation extends StatelessWidget {
  const Slide35Encapsulation({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Encapsulation",
      subtitle: "OOP Pillar #4: Data Protection",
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
                  "Encapsulation is the bundling of data and methods that operate on that data within a single unit (class).",
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: AppTheme.textPrimary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "• Restricts direct access to some of an object's components\n• Uses private variables (prefix with '_')\n• Exposes data via Getters and Setters",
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
                  """class BankAccount {
  // Private variable
  double _balance = 0.0;
  
  // Getter
  double get balance => _balance;
  
  // Setter with validation
  set deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
  }
}

void main() {
  var account = BankAccount();
  account.deposit = 100.0;
  print(account.balance); // 100.0
  // account._balance = 5000; // Error!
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
