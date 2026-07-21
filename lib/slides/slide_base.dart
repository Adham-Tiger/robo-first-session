import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class SlideBase extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? action;

  const SlideBase({
    super.key,
    required this.title,
    this.subtitle,
    required this.child,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: AppTheme.backgroundGradient),
      child: Stack(
        children: [
          // Starry Space Background
          Positioned.fill(child: CustomPaint(painter: StarrySkyPainter())),

          // Perspective grid
          Positioned.fill(
            child: CustomPaint(
              painter: PerspectiveGridPainter(gridColor: AppTheme.neonPurple),
            ),
          ),

          // Background glowing particles / abstract shapes
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.neonCyan.withValues(
                      alpha: AppTheme.isDarkMode.value ? 0.08 : 0.04,
                    ),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -150,
            left: -150,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.neonPurple.withValues(
                      alpha: AppTheme.isDarkMode.value ? 0.08 : 0.04,
                    ),
                    blurRadius: 120,
                    spreadRadius: 60,
                  ),
                ],
              ),
            ),
          ),

          // Main Content
          SafeArea(
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 1200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 40.0,
                  vertical: 24.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Slide Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (subtitle != null) ...[
                              Text(
                                    subtitle!.toUpperCase(),
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.neonCyan,
                                      letterSpacing: 2.0,
                                    ),
                                  )
                                  .animate()
                                  .fadeIn(duration: 300.ms)
                                  .slideX(begin: -0.2),
                              const SizedBox(height: 4),
                            ],
                            Text(
                                  title,
                                  style: GoogleFonts.outfit(
                                    fontSize: 34,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textPrimary,
                                    shadows: AppTheme.isDarkMode.value
                                        ? [
                                            Shadow(
                                              color: AppTheme.neonCyan
                                                  .withValues(alpha: 0.3),
                                              blurRadius: 10,
                                            ),
                                          ]
                                        : [],
                                  ),
                                )
                                .animate()
                                .fadeIn(duration: 400.ms)
                                .slideX(begin: -0.1),
                          ],
                        ),
                        if (action != null)
                          action!.animate().fadeIn(duration: 400.ms)
                        else
                          // Logo Branding
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: AppTheme.neonCyan.withValues(
                                      alpha: 0.3,
                                    ),
                                    width: 1.5,
                                  ),
                                  boxShadow: AppTheme.isDarkMode.value
                                      ? [
                                          BoxShadow(
                                            color: AppTheme.neonCyan.withValues(
                                              alpha: 0.15,
                                            ),
                                            blurRadius: 6,
                                          ),
                                        ]
                                      : [],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.asset(
                                    'lib/assets/RoboTech Logo.jpg',
                                    height: 38,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 2,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.neonCyan,
                            AppTheme.neonPurple.withValues(alpha: 0.5),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Slide Body
                    Expanded(child: Center(child: child)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StarrySkyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final isDark = AppTheme.isDarkMode.value;
    final paint = Paint();
    const int starCount = 100;

    for (int i = 0; i < starCount; i++) {
      // Deterministic hash positions
      final double xRaw = (sin(i * 12345.67) * 0.5 + 0.5);
      final double yRaw = (cos(i * 98765.43) * 0.5 + 0.5);
      final double sizeRaw = (sin(i * 4567.89) * 0.5 + 0.5);
      final double opacityRaw = (cos(i * 3456.78) * 0.5 + 0.5);

      final double x = xRaw * size.width;
      final double y = yRaw * size.height;
      final double starSize = 0.5 + sizeRaw * 1.5;
      final double opacity = 0.15 + opacityRaw * 0.65;

      paint.color = (isDark ? Colors.white : Colors.black87).withValues(
        alpha: isDark ? opacity : opacity * 0.15,
      );
      canvas.drawCircle(Offset(x, y), starSize, paint);

      if (isDark && starSize > 1.3) {
        final glowPaint = Paint()
          ..color = AppTheme.neonCyan.withValues(alpha: opacity * 0.25);
        canvas.drawCircle(Offset(x, y), starSize * 2.5, glowPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant StarrySkyPainter oldDelegate) => true;
}

class PerspectiveGridPainter extends CustomPainter {
  final Color gridColor;

  PerspectiveGridPainter({required this.gridColor});

  @override
  void paint(Canvas canvas, Size size) {
    final isDark = AppTheme.isDarkMode.value;
    // Draw perspective grid at the bottom
    final vanishingPointBottom = Offset(size.width / 2, size.height * 0.2);
    const int linesCount = 20;

    for (int i = 0; i <= linesCount; i++) {
      final double progress = i / linesCount;
      final double targetX = size.width * (progress * 2.0 - 0.5);
      final targetPoint = Offset(targetX, size.height);

      final gradient = LinearGradient(
        colors: [
          gridColor.withValues(alpha: 0.0),
          gridColor.withValues(alpha: isDark ? 0.12 : 0.05),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );

      final linePaint = Paint()
        ..shader = gradient.createShader(
          Rect.fromPoints(vanishingPointBottom, targetPoint),
        )
        ..strokeWidth = 0.8;

      canvas.drawLine(vanishingPointBottom, targetPoint, linePaint);
    }

    const int horizontalLinesCount = 10;
    for (int i = 0; i < horizontalLinesCount; i++) {
      final double progress = i / horizontalLinesCount;
      final double y =
          vanishingPointBottom.dy +
          (size.height - vanishingPointBottom.dy) * (progress * progress);
      final double opacity = progress * (isDark ? 0.12 : 0.05);

      final hPaint = Paint()
        ..color = gridColor.withValues(alpha: opacity)
        ..strokeWidth = 0.6;

      canvas.drawLine(Offset(0, y), Offset(size.width, y), hPaint);
    }

    // Draw perspective grid at the top
    final vanishingPointTop = Offset(size.width / 2, size.height * 0.8);
    for (int i = 0; i <= linesCount; i++) {
      final double progress = i / linesCount;
      final double targetX = size.width * (progress * 2.0 - 0.5);
      final targetPoint = Offset(targetX, 0);

      final gradient = LinearGradient(
        colors: [
          gridColor.withValues(alpha: 0.0),
          gridColor.withValues(alpha: isDark ? 0.12 : 0.05),
        ],
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
      );

      final linePaint = Paint()
        ..shader = gradient.createShader(
          Rect.fromPoints(vanishingPointTop, targetPoint),
        )
        ..strokeWidth = 0.8;

      canvas.drawLine(vanishingPointTop, targetPoint, linePaint);
    }

    for (int i = 0; i < horizontalLinesCount; i++) {
      final double progress = i / horizontalLinesCount;
      final double y = vanishingPointTop.dy * (1.0 - progress * progress);
      final double opacity = progress * (isDark ? 0.12 : 0.05);

      final hPaint = Paint()
        ..color = gridColor.withValues(alpha: opacity)
        ..strokeWidth = 0.6;

      canvas.drawLine(Offset(0, y), Offset(size.width, y), hPaint);
    }
  }

  @override
  bool shouldRepaint(covariant PerspectiveGridPainter oldDelegate) => true;
}
