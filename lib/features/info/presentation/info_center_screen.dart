import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';

class InfoCenterScreen extends StatelessWidget {
  const InfoCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.menu_book_outlined,
                  color: colorScheme.primary,
                  size: 30,
                ),
                const SizedBox(
                  height: AppSpacing.sm,
                ),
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
                  leading: Icon(
                    Icons.explore_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.auto_stories_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.school_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.calendar_month_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.volunteer_activism_outlined,
                    color: colorScheme.primary,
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
                  leading: Icon(
                    Icons.celebration_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.mosque_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.flag_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.compare_arrows_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.calendar_month_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.directions_walk_outlined,
                    color: colorScheme.primary,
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
                  leading: Icon(
                    Icons.help_outline,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.mosque_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.clean_hands_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.shower_outlined,
                    color: colorScheme.primary,
                  ),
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
                  leading: Icon(
                    Icons.volunteer_activism_outlined,
                    color: colorScheme.primary,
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
                  leading: Icon(
                    Icons.event_note_outlined,
                    color: colorScheme.primary,
                  ),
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
