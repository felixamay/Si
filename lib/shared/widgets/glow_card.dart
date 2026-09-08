import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';
import '../../core/constants/app_strings.dart';

/// Elevated surface with a soft gold/violet halo — the core SI card.
class GlowCard extends StatefulWidget {
  const GlowCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.semanticLabel,
    this.accent,
    this.enabled = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final String? semanticLabel;
  final Color? accent;
  final bool enabled;

  @override
  State<GlowCard> createState() => _GlowCardState();
}

class _GlowCardState extends State<GlowCard> {
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    final glow = context.glow;
    final accent = widget.accent ?? Theme.of(context).colorScheme.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final card = AnimatedScale(
      scale: _pressed ? 0.985 : 1,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: (widget.accent ?? glow.cardBorder).withValues(
              alpha: _pressed ? 0.85 : 0.55,
            ),
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              glow.cardFill,
              glow.cardFill.withValues(alpha: isDark ? 0.72 : 0.94),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: (widget.accent ?? glow.gold).withValues(
                alpha: isDark ? 0.28 : 0.16,
              ),
              blurRadius: _pressed ? 10 : 22,
              spreadRadius: 0,
              offset: const Offset(0, 8),
            ),
            BoxShadow(
              color: glow.violet.withValues(alpha: isDark ? 0.2 : 0.08),
              blurRadius: 32,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: Stack(
            children: [
              Positioned(
                top: -30,
                right: -20,
                child: IgnorePointer(
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          accent.withValues(alpha: isDark ? 0.22 : 0.12),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(padding: widget.padding, child: widget.child),
            ],
          ),
        ),
      ),
    );

    if (widget.onTap == null || !widget.enabled) {
      return Semantics(
        container: true,
        label: widget.semanticLabel,
        child: card,
      );
    }

    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.semanticLabel,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          onTap: () {
            HapticFeedback.selectionClick();
            widget.onTap?.call();
          },
          onHighlightChanged: (value) => setState(() => _pressed = value),
          child: card,
        ),
      ),
    );
  }
}
