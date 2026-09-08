import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// Animated indigo/purple field with a faint gold nebula and twinkling stars.
class CosmicBackground extends StatefulWidget {
  const CosmicBackground({super.key, required this.child});

  final Widget child;

  @override
  State<CosmicBackground> createState() => _CosmicBackgroundState();
}

class _CosmicBackgroundState extends State<CosmicBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 10),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final glow = context.glow;

    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? const [
                      Color(0xFF07041A),
                      Color(0xFF140A33),
                      Color(0xFF1C0B3C),
                      Color(0xFF0A061C),
                    ]
                  : const [
                      Color(0xFFF7F1FF),
                      Color(0xFFEDE3FF),
                      Color(0xFFFFF6E8),
                      Color(0xFFF3ECFF),
                    ],
            ),
          ),
        ),
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.0, -0.55),
                radius: 1.05,
                colors: [
                  glow.violet.withValues(alpha: isDark ? 0.45 : 0.22),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.85, 0.95),
                radius: 0.85,
                colors: [
                  glow.gold.withValues(alpha: isDark ? 0.22 : 0.14),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        IgnorePointer(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                painter: StarFieldPainter(
                  twinkle: _controller.value,
                  color: glow.star,
                  density: isDark ? 1 : 0.55,
                ),
              );
            },
          ),
        ),
        ColoredBox(
          color: scheme.surface.withValues(alpha: 0),
          child: widget.child,
        ),
      ],
    );
  }
}

class StarFieldPainter extends CustomPainter {
  StarFieldPainter({
    required this.twinkle,
    required this.color,
    this.density = 1,
  });

  final double twinkle;
  final Color color;
  final double density;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final random = math.Random(42);
    final count = (90 * density).round();
    final paint = Paint();

    for (var i = 0; i < count; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height;
      final radius = 0.4 + random.nextDouble() * 1.35;
      final phase = random.nextDouble();
      final pulse =
          0.35 + 0.65 * (0.5 + 0.5 * math.sin((twinkle + phase) * math.pi * 2));
      paint.color = color.withValues(alpha: color.a * pulse);
      canvas.drawCircle(Offset(dx, dy), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant StarFieldPainter oldDelegate) {
    return oldDelegate.twinkle != twinkle ||
        oldDelegate.color != color ||
        oldDelegate.density != density;
  }
}
