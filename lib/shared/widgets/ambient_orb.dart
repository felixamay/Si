import 'package:flutter/material.dart';

/// Slow breathing orb used as an ambient loading / presence cue.
class AmbientOrb extends StatefulWidget {
  const AmbientOrb({super.key, this.size = 88, this.label});

  final double size;
  final String? label;

  @override
  State<AmbientOrb> createState() => _AmbientOrbState();
}

class _AmbientOrbState extends State<AmbientOrb>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: widget.label ?? 'SI is present',
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = Curves.easeInOut.transform(_controller.value);
          final scale = 0.92 + (t * 0.08);
          final glow = 14.0 + (t * 18.0);
          return Transform.scale(
            scale: scale,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    scheme.primary.withValues(alpha: 0.95),
                    scheme.secondary.withValues(alpha: 0.55),
                    scheme.secondary.withValues(alpha: 0.0),
                  ],
                  stops: const [0.18, 0.55, 1],
                ),
                boxShadow: [
                  BoxShadow(
                    color: scheme.primary.withValues(alpha: 0.45),
                    blurRadius: glow,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
