import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../slide_base.dart';

class Slide2Agenda extends StatelessWidget {
  const Slide2Agenda({super.key});

  @override
  Widget build(BuildContext context) {
    return SlideBase(
      title: "Today's Agenda",
      subtitle: "Session Overview",
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildAgendaCard(
                number: "01",
                title: "Introduction",
                desc: "What is Mobile Development? Types of Mobile Apps, and why Flutter?",
                color: AppTheme.neonCyan,
                index: 0,
              ),
              const SizedBox(width: 24),
              _buildAgendaCard(
                number: "02",
                title: "Dart Basics",
                desc: "First lines of code, Programming Statements, and Data Types.",
                color: AppTheme.neonPurple,
                index: 1,
              ),
              const SizedBox(width: 24),
              _buildAgendaCard(
                number: "03",
                title: "Variables",
                desc: "Declaring variables, memory allocation, and String methods.",
                color: AppTheme.neonOrange,
                index: 2,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAgendaCard({
    required String number,
    required String title,
    required String desc,
    required Color color,
    required int index,
  }) {
    return Container(
      width: 280,
      height: 340,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.03),
            blurRadius: 20,
            spreadRadius: 1,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            number,
            style: GoogleFonts.outfit(
              fontSize: 48,
              fontWeight: FontWeight.w900,
              color: color.withValues(alpha: 0.2),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: AppTheme.textSecondary,
              height: 1.5,
            ),
          ),
          const Spacer(),
          Container(
            width: double.infinity,
            height: 3,
            decoration: BoxDecoration(
              color: color,
              boxShadow: [
                BoxShadow(
                  color: color,
                  blurRadius: 8,
                )
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: (200 * index).ms, duration: 600.ms)
        .slideY(begin: 0.1, curve: Curves.easeOutQuad);
  }
}
