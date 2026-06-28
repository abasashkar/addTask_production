import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class HeroCard extends StatelessWidget {
  const HeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 460;
        final titleSize = compact ? 24.0 : 30.0;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: AppColors.heroGradient,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.38),
                blurRadius: 36,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Decorative abstract shapes on the right side.
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(26),
                  child: CustomPaint(painter: _ShapesPainter()),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  compact ? 22 : 30,
                  26,
                  compact ? 22 : 30,
                  26,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'E-COMMERCE 2.0',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.5,
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Top Rating\nProject',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: titleSize,
                        height: 1.12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 280),
                      child: Text(
                        'Trending project with high rating, '
                        'hosted by the design team.',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 12.5,
                          height: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const _LearnMoreButton(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LearnMoreButton extends StatelessWidget {
  const _LearnMoreButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            'Learn More',
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
          SizedBox(width: 6),
          Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.primary),
        ],
      ),
    );
  }
}

/// Paints the floating 3D-ish geometric shapes seen on the hero card.
class _ShapesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final right = size.width;
    final h = size.height;

    // Soft glow blobs.
    canvas.drawCircle(
      Offset(right - 90, h * 0.30),
      120,
      Paint()..color = Colors.white.withValues(alpha: 0.05),
    );
    canvas.drawCircle(
      Offset(right - 30, h * 0.85),
      70,
      Paint()..color = Colors.white.withValues(alpha: 0.04),
    );

    // Pink sphere with a soft highlight.
    final sphereCenter = Offset(right - 75, h * 0.32);
    canvas.drawCircle(
      sphereCenter,
      30,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFA6C1), Color(0xFFFF6B9D)],
        ).createShader(Rect.fromCircle(center: sphereCenter, radius: 30)),
    );
    canvas.drawCircle(
      sphereCenter.translate(-9, -9),
      7,
      Paint()..color = Colors.white.withValues(alpha: 0.5),
    );

    // Blue ring.
    canvas.drawCircle(
      Offset(right - 150, h * 0.72),
      20,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 9
        ..color = const Color(0xFF7FB2FF).withValues(alpha: 0.9),
    );

    // Rotated cube.
    _drawCube(canvas, Offset(right - 95, h * 0.78), 26);

    // Tilted capsule.
    canvas.save();
    canvas.translate(right - 175, h * 0.30);
    canvas.rotate(-0.5);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: 54, height: 22),
        const Radius.circular(11),
      ),
      Paint()..color = const Color(0xFFC4A7FF).withValues(alpha: 0.9),
    );
    canvas.restore();
  }

  void _drawCube(Canvas canvas, Offset center, double s) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(math.pi / 5);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: s, height: s),
        const Radius.circular(7),
      ),
      Paint()..color = const Color(0xFF8A4FF0),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
