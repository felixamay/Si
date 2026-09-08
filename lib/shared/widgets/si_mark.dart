import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';

/// Wordmark + orbit glyph used across SI screens.
class SiMark extends StatelessWidget {
  const SiMark({
    super.key,
    this.size = 72,
    this.showWordmark = true,
    this.compact = false,
  });

  final double size;
  final bool showWordmark;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final glyph = SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _SiGlyphPainter(
          gold: scheme.primary,
          violet: scheme.secondary,
        ),
      ),
    );

    if (!showWordmark) return glyph;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        glyph,
        SizedBox(height: compact ? 8 : 14),
        Text(
          AppStrings.appName,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                letterSpacing: compact ? 8 : 12,
              ),
        ),
        if (!compact) ...[
          const SizedBox(height: 4),
          Text(
            AppStrings.appTagline.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: scheme.primary,
                ),
          ),
        ],
      ],
    );
  }
}

class _SiGlyphPainter extends CustomPainter {
  _SiGlyphPainter({required this.gold, required this.violet});

  final Color gold;
  final Color violet;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = size.shortestSide / 2;

    final halo = Paint()
      ..color = gold.withValues(alpha: 0.18)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    canvas.drawCircle(center, r * 0.92, halo);

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = gold.withValues(alpha: 0.85);
    canvas.drawCircle(center, r * 0.78, ring);

    final inner = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = violet.withValues(alpha: 0.7);
    canvas.drawCircle(center, r * 0.58, inner);

    final core = Paint()
      ..shader = RadialGradient(
        colors: [gold, gold.withValues(alpha: 0.15)],
      ).createShader(Rect.fromCircle(center: center, radius: r * 0.22));
    canvas.drawCircle(center, r * 0.16, core);

    final tick = Paint()
      ..color = gold
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 4; i++) {
      final angle = i * (math.pi / 2);
      final from = Offset(
        center.dx + (r * 0.86) * math.cos(angle),
        center.dy + (r * 0.86) * math.sin(angle),
      );
      final to = Offset(
        center.dx + (r * 0.96) * math.cos(angle),
        center.dy + (r * 0.96) * math.sin(angle),
      );
      canvas.drawLine(from, to, tick);
    }
  }

  @override
  bool shouldRepaint(covariant _SiGlyphPainter oldDelegate) {
    return oldDelegate.gold != gold || oldDelegate.violet != violet;
  }
}
