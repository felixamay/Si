import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/glow_card.dart';
import '../../../shared/widgets/section_header.dart';

class DreamsScreen extends StatelessWidget {
  const DreamsScreen({super.key});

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
                const SectionHeader(
                  eyebrow: 'Journal',
                  title: 'Dreams',
                  subtitle:
                      'Describe what visited you in the night. SI will read symbols, emotion, and theme.',
                ),
                const SizedBox(height: AppSpacing.lg),
                Semantics(
                  textField: true,
                  label: 'Search dreams',
                  child: TextField(
                    enabled: false,
                    decoration: InputDecoration(
                      hintText: 'Search by symbol, mood, or date',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: scheme.surface.withValues(alpha: 0.55),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        borderSide: BorderSide(color: scheme.outline),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        borderSide: BorderSide(color: scheme.outline),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                GlowCard(
                  semanticLabel: 'Empty dream journal',
                  child: Column(
                    children: [
                      Icon(
                        Icons.nights_stay_outlined,
                        size: 48,
                        color: scheme.primary,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'No dreams yet',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'When you record a dream, SI will return a structured interpretation — summary, symbols, tone, and a question to sit with.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      FilledButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text(AppStrings.scaffoldHint)),
                          );
                        },
                        icon: const Icon(Icons.edit_note),
                        label: const Text('Record a dream'),
                        style: FilledButton.styleFrom(
                          backgroundColor: scheme.primary,
                          foregroundColor: scheme.onPrimary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                GlowCard(
                  semanticLabel: 'Symbol library',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text(AppStrings.scaffoldHint)),
                    );
                  },
                  child: Row(
                    children: [
                      Icon(Icons.menu_book_outlined, color: scheme.secondary),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Symbol library',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              'A glossary of common dream images',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const ComingSoonChip(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
