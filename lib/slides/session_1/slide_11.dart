import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide11Datatypes extends StatelessWidget {
  const Slide11Datatypes({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Our Famous Data Types",
      subtitle: "Dart Basics",
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Click on a card to inspect the Data Type:",
            style: GoogleFonts.outfit(
              fontSize: 16,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: _buildTypeCard(
                    typeName: "int",
                    desc:
                        "Integer values. Whole numbers with no decimal points.",
                    limit: "Values can be from -2^63 to 2^63 - 1.",
                    example: "int age = 20;",
                    color: AppTheme.neonCyan,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildTypeCard(
                    typeName: "double",
                    desc: "Decimal numbers. Floating-point values.",
                    limit: "Supports arbitrary decimals (64-bit precision).",
                    example: "double price = 99.95;",
                    color: AppTheme.neonPurple,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildTypeCard(
                    typeName: "String",
                    desc: "Stores text characters, words, sentences.",
                    limit: "Enclosed in single or double quotes.",
                    example: "String name = \"Shady\";",
                    color: AppTheme.neonOrange,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildTypeCard(
                    typeName: "bool",
                    desc: "Boolean flag representing facts/states.",
                    limit: "Can hold ONLY two values: true or false.",
                    example: "bool isCool = true;",
                    color: AppTheme.neonGreen,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeCard({
    required String typeName,
    required String desc,
    required String limit,
    required String example,
    required Color color,
  }) {
    return FlipCardWidget(
      front: Container(
        width: 240,
        height: 320,
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
          boxShadow: [
            BoxShadow(color: color.withValues(alpha: 0.05), blurRadius: 15),
          ],
        ),
        child: FittedBox(
          fit: BoxFit.fitHeight,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(35),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  typeName[0].toUpperCase() + typeName.substring(1),
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: color,
                  ),
                ),
              ),
              //over design 
              // const SizedBox(height: 24),
              // Text(
              //   typeName.toUpperCase(),
              //   style: GoogleFonts.outfit(
              //     fontSize: 28,
              //     fontWeight: FontWeight.w900,
              //     color: Colors.white,
              //   ),
              // ),
              const SizedBox(height: 16),
              Text(
                "Click to Flip",
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  color: AppTheme.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
      back: Container(
        width: 240,
        height: 320,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.darkBgSecondary,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.6), width: 2),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                typeName.toUpperCase(),
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                desc,
                style: GoogleFonts.outfit(fontSize: 14, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                limit,
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              Divider(color: Colors.white24),
              const SizedBox(height: 10),
              Text(
                "Declaration Example:",
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  example,
                  style: GoogleFonts.firaCode(
                    fontSize: 11,
                    color: Colors.lightGreenAccent,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom simple flip card widget using standard flutter animation
class FlipCardWidget extends StatefulWidget {
  final Widget front;
  final Widget back;

  const FlipCardWidget({super.key, required this.front, required this.back});

  @override
  State<FlipCardWidget> createState() => _FlipCardWidgetState();
}

class _FlipCardWidgetState extends State<FlipCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isFront = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleCard() {
    if (_isFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() {
      _isFront = !_isFront;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleCard,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final transform = Matrix4.identity()
            ..setEntry(3, 2, 0.001) // perspective
            ..rotateY(_animation.value * pi);
          return Transform(
            transform: transform,
            alignment: Alignment.center,
            child: _animation.value < 0.55
                ? widget.front
                : Transform(
                    transform: Matrix4.identity()..rotateY(pi),
                    alignment: Alignment.center,
                    child: widget.back,
                  ),
          );
        },
      ),
    );
  }
}
