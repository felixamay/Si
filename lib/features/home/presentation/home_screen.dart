import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/ambient_orb.dart';
import '../../../shared/widgets/glow_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/si_mark.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _greeting(DateTime now) {
    final hour = now.hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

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
              children: [
                Row(
                  children: [
                    const SiMark(size: 44, showWordmark: false),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _greeting(DateTime.now()).toUpperCase(),
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: scheme.primary),
                          ),
                          Text(
                            'SI is listening',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Center(
                  child: Column(
                    children: [
                      const AmbientOrb(size: 96, label: 'SI presence'),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        AppStrings.personaLine,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                GlowCard(
                  semanticLabel: 'Today’s reading',
                  onTap: () => context.go('/readings'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.wb_twilight, color: scheme.primary),
                          const SizedBox(width: 8),
                          Text(
                            'DAILY READING',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: scheme.primary),
                          ),
                          const Spacer(),
                          const ComingSoonChip(),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'A quiet thread through the day',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Your personalized daily reading will appear here once SI is connected.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: GlowCard(
                        semanticLabel: 'Open dream journal',
                        padding: const EdgeInsets.all(AppSpacing.md),
                        onTap: () => context.go('/dreams'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.nights_stay, color: scheme.secondary),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              'Dreams',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Capture last night',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: GlowCard(
                        semanticLabel: 'Open fortune readings',
                        padding: const EdgeInsets.all(AppSpacing.md),
                        accent: scheme.secondary,
                        onTap: () => context.go('/readings'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.style, color: scheme.primary),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              'Ask SI',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'A question, a card',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                const DisclaimerText(text: AppStrings.disclaimer),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
