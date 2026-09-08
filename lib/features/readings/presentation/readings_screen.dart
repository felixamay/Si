import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/glow_card.dart';
import '../../../shared/widgets/section_header.dart';

class ReadingsScreen extends StatelessWidget {
  const ReadingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.page,
              AppSpacing.lg,
              AppSpacing.page,
              AppSpacing.xxl,
            ),
            sliver: SliverList.list(
              children: const [
                SectionHeader(
                  eyebrow: 'Fortune',
                  title: 'Readings',
                  subtitle:
                      'Ask a question, draw a card, or sit with a daily thread of insight.',
                ),
                SizedBox(height: AppSpacing.lg),
                _ReadingModeCard(
                  icon: Icons.wb_twilight_outlined,
                  title: 'Daily reading',
                  body: 'One quietly generated insight each day, shaped by your profile.',
                ),
                SizedBox(height: AppSpacing.sm),
                _ReadingModeCard(
                  icon: Icons.chat_bubble_outline,
                  title: 'Ask SI',
                  body: 'A free-text question about what may unfold.',
                ),
                SizedBox(height: AppSpacing.sm),
                _ReadingModeCard(
                  icon: Icons.style_outlined,
                  title: 'Card pull',
                  body: 'An animated draw. SI interprets the card with your question.',
                ),
                SizedBox(height: AppSpacing.sm),
                _ReadingModeCard(
                  icon: Icons.pin_outlined,
                  title: 'Numerology',
                  body: 'A snapshot derived from your birth date, if you choose to share it.',
                ),
                SizedBox(height: AppSpacing.lg),
                DisclaimerText(text: AppStrings.disclaimer),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadingModeCard extends StatelessWidget {
  const _ReadingModeCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GlowCard(
      semanticLabel: '$title reading mode',
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.scaffoldHint)),
        );
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.primary, size: 28),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(body, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          const ComingSoonChip(),
        ],
      ),
    );
  }
}
