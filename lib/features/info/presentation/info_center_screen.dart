import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';

class InfoCenterScreen extends StatelessWidget {
  const InfoCenterScreen({super.key});

  Widget _leadingBadge(ColorScheme colorScheme, IconData icon) {
    return ExcludeSemantics(
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 20,
          color: colorScheme.primary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.infoCenterTitle,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(
          AppSpacing.lg,
        ),
        children: [
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppBorderRadius.lg),
                  ),
                  child: SizedBox(
                    height: 140,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          AppAssets.infoCenterHero,
                          fit: BoxFit.cover,
                          excludeFromSemantics: true,
                          errorBuilder: (_, __, ___) => Container(
                            color: colorScheme.primaryContainer
                                .withValues(alpha: 0.55),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.menu_book_outlined,
                              color: colorScheme.primary,
                              size: 40,
                            ),
                          ),
                        ),
                        if (isDark)
                          ColoredBox(
                            color: colorScheme.surface.withValues(alpha: 0.25),
                          ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.infoCenterWelcomeTitle,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(
                        height: AppSpacing.xs,
                      ),
                      Text(
                        l10n.infoCenterWelcomeDesc,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: AppSpacing.xl,
          ),
          Text(
            l10n.infoCenterLearningGuides,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(
            height: AppSpacing.sm,
          ),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: _leadingBadge(colorScheme, Icons.explore_outlined),
                  title: Text(
                    l10n.newMuslimJourneyTitle,
                  ),
                  subtitle: Text(
                    l10n.newMuslimJourneyMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.newMuslimJourney,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading:
                      _leadingBadge(colorScheme, Icons.auto_stories_outlined),
                  title: Text(
                    l10n.islamFoundationsTitle,
                  ),
                  subtitle: Text(
                    l10n.islamFoundationsMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.islamFoundations,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  key: const ValueKey('infoCenterElifbaTile'),
                  leading: _leadingBadge(colorScheme, Icons.school_outlined),
                  title: Text(
                    l10n.elifbaTitle,
                  ),
                  subtitle: Text(
                    l10n.elifbaMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.elifba,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: AppSpacing.xl,
          ),
          Text(
            l10n.infoCenterWorshipGuides,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(
            height: AppSpacing.sm,
          ),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading:
                      _leadingBadge(colorScheme, Icons.calendar_month_outlined),
                  title: Text(
                    l10n.ramadanGuideTitle,
                  ),
                  subtitle: Text(
                    l10n.ramadanGuideMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.ramadanGuide,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _leadingBadge(
                    colorScheme,
                    Icons.volunteer_activism_outlined,
                  ),
                  title: Text(
                    l10n.qurbanGuideTitle,
                  ),
                  subtitle: Text(
                    l10n.qurbanGuideMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.qurbanGuide,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading:
                      _leadingBadge(colorScheme, Icons.celebration_outlined),
                  title: Text(
                    l10n.qurbanEidGuideTitle,
                  ),
                  subtitle: Text(
                    l10n.qurbanEidGuideMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.qurbanEidGuide,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _leadingBadge(colorScheme, Icons.mosque_outlined),
                  title: Text(
                    l10n.hajjFundamentalsTitle,
                  ),
                  subtitle: Text(
                    l10n.hajjFundamentalsMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.hajjFundamentals,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _leadingBadge(colorScheme, Icons.flag_outlined),
                  title: Text(
                    l10n.ihramRulesTitle,
                  ),
                  subtitle: Text(
                    l10n.ihramRulesMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.ihramRules,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading:
                      _leadingBadge(colorScheme, Icons.compare_arrows_outlined),
                  title: Text(
                    l10n.hajjTypesTitle,
                  ),
                  subtitle: Text(
                    l10n.hajjTypesMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.hajjTypes,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading:
                      _leadingBadge(colorScheme, Icons.calendar_month_outlined),
                  title: Text(
                    l10n.hajjDaysTitle,
                  ),
                  subtitle: Text(
                    l10n.hajjDaysMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.hajjDays,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _leadingBadge(
                    colorScheme,
                    Icons.directions_walk_outlined,
                  ),
                  title: Text(
                    l10n.umrahGuideTitle,
                  ),
                  subtitle: Text(
                    l10n.umrahGuideMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.umrahGuide,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _leadingBadge(colorScheme, Icons.help_outline),
                  title: Text(
                    l10n.hajjSpecialCasesTitle,
                  ),
                  subtitle: Text(
                    l10n.hajjSpecialCasesMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.hajjSpecialCases,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _leadingBadge(colorScheme, Icons.mosque_outlined),
                  title: Text(
                    l10n.prayerGuideTitle,
                  ),
                  subtitle: Text(
                    l10n.prayerGuideMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.prayerGuide,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading:
                      _leadingBadge(colorScheme, Icons.clean_hands_outlined),
                  title: Text(
                    l10n.wuduGuideTitle,
                  ),
                  subtitle: Text(
                    l10n.wuduGuideMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.wuduGuide,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _leadingBadge(colorScheme, Icons.shower_outlined),
                  title: Text(
                    l10n.ghuslGuideTitle,
                  ),
                  subtitle: Text(
                    l10n.ghuslGuideMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.ghuslGuide,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _leadingBadge(
                    colorScheme,
                    Icons.volunteer_activism_outlined,
                  ),
                  title: Text(
                    l10n.duasTitle,
                  ),
                  subtitle: Text(
                    l10n.duasMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.duas,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  key: const ValueKey('infoCenterReligiousDaysTile'),
                  leading:
                      _leadingBadge(colorScheme, Icons.event_note_outlined),
                  title: Text(
                    l10n.religiousDaysCalendarTitle,
                  ),
                  subtitle: Text(
                    l10n.religiousDaysMenuDesc,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () => context.push(
                    AppRoutes.religiousDays,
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
