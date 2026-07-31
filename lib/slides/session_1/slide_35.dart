import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide35Encapsulation extends StatefulWidget {
  const Slide35Encapsulation({super.key});

  @override
  State<Slide35Encapsulation> createState() => _Slide35EncapsulationState();
}

class _Slide35EncapsulationState extends State<Slide35Encapsulation> {
  double _balance = 100.0;
  String _consoleOutput = 'BankAccount object initialized. _balance is encapsulated inside private scope.';
  bool _isVaultError = false;
  bool _isVaultSuccess = false;

  void _tryDirectAccess() {
    setState(() {
      _isVaultError = true;
      _isVaultSuccess = false;
      _consoleOutput = '❌ COMPILER ERROR: The setter \'_balance\' isn\'t defined for the class \'BankAccount\'.\nDirect access to private field \'_balance\' outside library is forbidden!';
    });
  }

  void _tryInvalidDeposit() {
    setState(() {
      _isVaultError = true;
      _isVaultSuccess = false;
      _consoleOutput = '⚠️ SETTER VALIDATION REJECTED:\nAttempted: account.deposit = -50.0\nRule: if (amount > 0)\nResult: Transaction blocked! Balance untouched at \$$_balance.';
    });
  }

  void _tryValidDeposit() {
    setState(() {
      _balance += 150.0;
      _isVaultError = false;
      _isVaultSuccess = true;
      _consoleOutput = '✅ SETTER VALIDATION PASSED:\nAttempted: account.deposit = 150.0\nRule: if (amount > 0) -> TRUE!\nResult: _balance updated to \$$_balance.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Encapsulation",
      subtitle: "OOP Pillar #4: Data Protection & Access Control",
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Panel: Concept & Security Attack/Interaction Buttons
          Expanded(
            flex: 5,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Concept card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppTheme.neonGreen.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.security, color: AppTheme.neonGreen, size: 22),
                              const SizedBox(width: 8),
                              Text(
                                "ENCAPSULATION (Data Protection)",
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.neonGreen,
                                  fontSize: 14,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Bundles state and methods together while hiding private variables (prefix with '_'). Access is strictly controlled via public Getters & Validation Setters.",
                            style: GoogleFonts.outfit(color: AppTheme.textSecondary, fontSize: 13, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Test Actions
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
                            "TEST ACCESS & MUTATION ATTEMPTS:",
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonGreen,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Action 1: Direct Private Field Bypass (Error)
                          ElevatedButton.icon(
                            onPressed: _tryDirectAccess,
                            icon: const Icon(Icons.gavel, size: 16),
                            label: Text(
                              "Bypass: account._balance = -500;",
                              style: GoogleFonts.firaCode(fontSize: 12),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent.withValues(alpha: 0.2),
                              foregroundColor: Colors.redAccent,
                              minimumSize: const Size(double.infinity, 44),
                              alignment: Alignment.centerLeft,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Action 2: Invalid Setter (Validation Fail)
                          ElevatedButton.icon(
                            onPressed: _tryInvalidDeposit,
                            icon: const Icon(Icons.warning_amber, size: 16),
                            label: Text(
                              "Invalid Setter: account.deposit = -50;",
                              style: GoogleFonts.firaCode(fontSize: 12),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orangeAccent.withValues(alpha: 0.2),
                              foregroundColor: Colors.orangeAccent,
                              minimumSize: const Size(double.infinity, 44),
                              alignment: Alignment.centerLeft,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Action 3: Valid Setter (Pass)
                          ElevatedButton.icon(
                            onPressed: _tryValidDeposit,
                            icon: const Icon(Icons.check_circle_outline, size: 16),
                            label: Text(
                              "Valid Setter: account.deposit = 150;",
                              style: GoogleFonts.firaCode(fontSize: 12),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.neonGreen.withValues(alpha: 0.2),
                              foregroundColor: AppTheme.neonGreen,
                              minimumSize: const Size(double.infinity, 44),
                              alignment: Alignment.centerLeft,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right Panel: Visual Vault Simulator & Execution Console
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // Visual Bank Vault Container
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _isVaultError
                        ? Colors.redAccent.withValues(alpha: 0.1)
                        : (_isVaultSuccess ? AppTheme.neonGreen.withValues(alpha: 0.1) : Colors.black45),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _isVaultError
                          ? Colors.redAccent
                          : (_isVaultSuccess ? AppTheme.neonGreen : Colors.white10),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _isVaultError ? Icons.lock : Icons.lock_open,
                                color: _isVaultError ? Colors.redAccent : AppTheme.neonGreen,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "CLASS BankAccount VAULT",
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text("PRIVATE SCOPE", style: GoogleFonts.firaCode(fontSize: 10, color: Colors.white60)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Encapsulated Field: ", style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13)),
                          Text(
                            "double _balance = \$$_balance",
                            style: GoogleFonts.firaCode(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: AppTheme.neonGreen,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Console output log
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.neonGreen.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "SECURITY & MUTATION LOG:",
                          style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.neonGreen),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Text(
                              _consoleOutput,
                              style: GoogleFonts.firaCode(
                                fontSize: 12,
                                color: _isVaultError
                                    ? Colors.redAccent
                                    : (_isVaultSuccess ? Colors.lightGreenAccent : Colors.white70),
                                height: 1.4,
                              ),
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
}
