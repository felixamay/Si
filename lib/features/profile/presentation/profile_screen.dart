import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme_controller.dart';
import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/glow_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/si_mark.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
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
                  eyebrow: 'You',
                  title: 'Profile',
                  subtitle: 'Appearance, birth details, and how SI reaches you.',
                ),
                const SizedBox(height: AppSpacing.lg),
                GlowCard(
                  semanticLabel: 'SI profile header',
                  child: Column(
                    children: [
                      const SiMark(size: 64, compact: true),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Guest seeker',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Sign-in arrives with Firebase Auth',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'APPEARANCE',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: scheme.primary,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                GlowCard(
                  semanticLabel: 'Theme mode selector',
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Theme',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.dark,
                              icon: Icon(Icons.nights_stay),
                              label: Text('Dark'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.light,
                              icon: Icon(Icons.wb_sunny_outlined),
                              label: Text('Light'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.system,
                              icon: Icon(Icons.settings_suggest_outlined),
                              label: Text('System'),
                            ),
                          ],
                          selected: {mode},
                          onSelectionChanged: (value) {
                            ref.read(themeModeProvider.notifier).state =
                                value.first;
                          },
                          style: ButtonStyle(
                            visualDensity: VisualDensity.compact,
                            foregroundColor:
                                WidgetStateProperty.resolveWith((states) {
                              if (states.contains(WidgetState.selected)) {
                                return scheme.onPrimary;
                              }
                              return scheme.onSurface;
                            }),
                            backgroundColor:
                                WidgetStateProperty.resolveWith((states) {
                              if (states.contains(WidgetState.selected)) {
                                return scheme.primary;
                              }
                              return Colors.transparent;
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'SETTINGS',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: scheme.primary,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                const _SettingsTile(
                  icon: Icons.cake_outlined,
                  title: 'Birth details',
                  subtitle: 'Optional — used for astrology-flavored readings',
                ),
                const SizedBox(height: AppSpacing.sm),
                const _SettingsTile(
                  icon: Icons.notifications_outlined,
                  title: 'Notifications',
                  subtitle: 'Daily reading and dream-journal nudges',
                ),
                const SizedBox(height: AppSpacing.sm),
                const _SettingsTile(
                  icon: Icons.download_outlined,
                  title: 'Export data',
                  subtitle: 'Download your journal and reading history',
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

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GlowCard(
      semanticLabel: title,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.scaffoldHint)),
        );
      },
      child: Row(
        children: [
          Icon(icon, color: scheme.secondary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
        ],
      ),
    );
  }
}
