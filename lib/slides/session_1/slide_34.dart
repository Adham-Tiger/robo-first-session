import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide34Abstraction extends StatefulWidget {
  const Slide34Abstraction({super.key});

  @override
  State<Slide34Abstraction> createState() => _Slide34AbstractionState();
}

class _Slide34AbstractionState extends State<Slide34Abstraction> {
  String _selectedProvider = 'PayPal'; // PayPal, Stripe, Crypto
  double _amount = 150.0;
  bool _isProcessing = false;
  final List<String> _internalLogs = [];
  String _statusText = 'Ready to process payment via abstract interface.';

  Future<void> _processPayment() async {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
      _internalLogs.clear();
      _statusText = 'Caller invokes: processor.processPayment($_amount);';
    });

    List<String> steps = [];
    if (_selectedProvider == 'PayPal') {
      steps = [
        '1. Authenticating OAuth 2.0 Client Tokens...',
        '2. Verifying PayPal Account Balance & Currency...',
        '3. Executing PayPal Express Checkout API request...',
        '4. Success! Received Transaction ID #PAY-${DateTime.now().millisecondsSinceEpoch}',
      ];
    } else if (_selectedProvider == 'Stripe') {
      steps = [
        '1. Encrypting Credit Card Payload with RSA key...',
        '2. Triggering 3D-Secure Biometric Verification...',
        '3. Calling Stripe Charges V1 REST Endpoint...',
        '4. Success! Charge ID #ch_${DateTime.now().millisecondsSinceEpoch}',
      ];
    } else {
      steps = [
        '1. Signing transaction payload with Private Key...',
        '2. Broadcasting payload to Ethereum P2P Nodes...',
        '3. Waiting for Consensus Proof-of-Stake Validation...',
        '4. Success! Block Hash #0x${DateTime.now().millisecondsSinceEpoch.toRadixString(16)}',
      ];
    }

    for (var step in steps) {
      await Future.delayed(const Duration(milliseconds: 600));
      if (mounted) {
        setState(() {
          _internalLogs.add(step);
        });
      }
    }

    if (mounted) {
      setState(() {
        _isProcessing = false;
        _statusText = 'Payment Completed! Caller code remained 100% agnostic to backend implementation.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Abstraction",
      subtitle: "OOP Pillar #3: Hiding Internal Complexity",
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Panel: Concept & Interface Call Controls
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
                          color: AppTheme.neonOrange.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.visibility_off, color: AppTheme.neonOrange, size: 22),
                              const SizedBox(width: 8),
                              Text(
                                "ABSTRACTION (Contract)",
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.neonOrange,
                                  fontSize: 14,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Hides complex implementation mechanics behind an abstract interface contract. The caller only knows WHAT it does, not HOW it is done.",
                            style: GoogleFonts.outfit(color: AppTheme.textSecondary, fontSize: 13, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Controls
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
                            "SELECT BACKEND IMPLEMENTATION:",
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonOrange,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              _buildProviderChip('PayPal'),
                              const SizedBox(width: 6),
                              _buildProviderChip('Stripe'),
                              const SizedBox(width: 6),
                              _buildProviderChip('Crypto'),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Amount: \$$_amount", style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13)),
                              Wrap(
                                spacing: 6,
                                children: [50.0, 150.0, 500.0].map((amt) {
                                  return ChoiceChip(
                                    label: Text("\$$amt", style: GoogleFonts.outfit(fontSize: 11)),
                                    selected: _amount == amt,
                                    selectedColor: AppTheme.neonOrange,
                                    onSelected: (sel) {
                                      if (sel) setState(() => _amount = amt);
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _isProcessing ? null : _processPayment,
                              icon: const Icon(Icons.payment, size: 18),
                              label: Text(
                                "Call: processor.processPayment(\$$_amount)",
                                style: GoogleFonts.firaCode(fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.neonOrange,
                                foregroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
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

          // Right Panel: Hidden Implementation Details Visualizer
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // Abstract Interface vs Concrete Implementation Box
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "PUBLIC CONTRACT (ABSTRACT CLASS):",
                        style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: AppTheme.neonOrange),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "abstract class PaymentProcessor {\n  void processPayment(double amount);\n}",
                        style: GoogleFonts.firaCode(fontSize: 12, color: Colors.orangeAccent),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Hidden Internal Steps Box
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.neonOrange.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "HIDDEN IMPLEMENTATION DETAILS ($_selectedProvider):",
                              style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.neonOrange),
                            ),
                            if (_isProcessing)
                              SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.neonOrange),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _statusText,
                          style: GoogleFonts.outfit(fontSize: 12, color: Colors.white70, fontStyle: FontStyle.italic),
                        ),
                        const Divider(color: Colors.white12, height: 16),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _internalLogs.length,
                            itemBuilder: (context, idx) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 6.0),
                                child: Text(
                                  _internalLogs[idx],
                                  style: GoogleFonts.firaCode(fontSize: 11, color: Colors.lightGreenAccent),
                                ).animate().fadeIn().slideX(begin: 0.1),
                              );
                            },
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

  Widget _buildProviderChip(String name) {
    final isSel = _selectedProvider == name;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedProvider = name),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSel ? AppTheme.neonOrange.withValues(alpha: 0.2) : AppTheme.cardBg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isSel ? AppTheme.neonOrange : Colors.white10),
          ),
          child: Center(
            child: Text(
              name,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: isSel ? Colors.white : AppTheme.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
