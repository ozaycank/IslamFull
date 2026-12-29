import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../quran/domain/services/quran_search_service.dart';

enum _DuaCategory { all, everyday, afterPrayer, quranic }

class DuasScreen extends StatefulWidget {
  const DuasScreen({super.key});

  @override
  State<DuasScreen> createState() => _DuasScreenState();
}

class _DuasScreenState extends State<DuasScreen> {
  final TextEditingController _searchController = TextEditingController();
  _DuaCategory _selectedCategory = _DuaCategory.all;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matchesSearch(_DuaEntry dua, String rawQuery) {
    final trimmed = rawQuery.trim();
    if (trimmed.isEmpty) {
      return true;
    }

    if (QuranSearchService.containsArabicScript(trimmed)) {
      final normalizedQuery = QuranSearchService.normalizeArabic(trimmed);
      if (normalizedQuery.isEmpty) {
        return true;
      }
      return QuranSearchService.normalizeArabic(dua.arabic)
              .contains(normalizedQuery) ||
          QuranSearchService.normalizeArabic(dua.title)
              .contains(normalizedQuery) ||
          QuranSearchService.normalizeArabic(dua.meaning)
              .contains(normalizedQuery) ||
          QuranSearchService.normalizeArabic(dua.when)
              .contains(normalizedQuery);
    }

    final normalizedQuery = QuranSearchService.normalizeLatin(trimmed);
    if (normalizedQuery.isEmpty) {
      return true;
    }

    return QuranSearchService.normalizeLatin(dua.title)
            .contains(normalizedQuery) ||
        QuranSearchService.normalizeLatin(dua.when).contains(normalizedQuery) ||
        QuranSearchService.normalizeLatin(dua.transliteration)
            .contains(normalizedQuery) ||
        QuranSearchService.normalizeLatin(dua.meaning)
            .contains(normalizedQuery) ||
        QuranSearchService.normalizeLatin(dua.source).contains(normalizedQuery);
  }

  Future<void> _copyDua(_DuaEntry dua) async {
    final l10n = context.l10n;
    final formatted = [
      dua.title,
      dua.arabic,
      dua.transliteration,
      dua.meaning,
      '— ${dua.source}',
    ].join('\n\n');

    await Clipboard.setData(ClipboardData(text: formatted));

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.duaCopied),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final everydayDuas = <_DuaEntry>[
      _DuaEntry(
        id: 'wake',
        icon: Icons.wb_sunny_outlined,
        title: l10n.duaWakeTitle,
        when: l10n.duaWakeWhen,
        arabic: l10n.duaWakeArabic,
        transliteration: l10n.duaWakeTransliteration,
        meaning: l10n.duaWakeMeaning,
        source: l10n.duaWakeSource,
      ),
      _DuaEntry(
        id: 'sleep',
        icon: Icons.bedtime_outlined,
        title: l10n.duaSleepTitle,
        when: l10n.duaSleepWhen,
        arabic: l10n.duaSleepArabic,
        transliteration: l10n.duaSleepTransliteration,
        meaning: l10n.duaSleepMeaning,
        source: l10n.duaSleepSource,
      ),
      _DuaEntry(
        id: 'leaving_home',
        icon: Icons.door_front_door_outlined,
        title: l10n.duaLeavingHomeTitle,
        when: l10n.duaLeavingHomeWhen,
        arabic: l10n.duaLeavingHomeArabic,
        transliteration: l10n.duaLeavingHomeTransliteration,
        meaning: l10n.duaLeavingHomeMeaning,
        source: l10n.duaLeavingHomeSource,
      ),
      _DuaEntry(
        id: 'restroom',
        icon: Icons.wash_outlined,
        title: l10n.duaRestroomTitle,
        when: l10n.duaRestroomWhen,
        arabic: l10n.duaRestroomArabic,
        transliteration: l10n.duaRestroomTransliteration,
        meaning: l10n.duaRestroomMeaning,
        source: l10n.duaRestroomSource,
      ),
      _DuaEntry(
        id: 'after_meal',
        icon: Icons.restaurant_outlined,
        title: l10n.duaAfterMealTitle,
        when: l10n.duaAfterMealWhen,
        arabic: l10n.duaAfterMealArabic,
        transliteration: l10n.duaAfterMealTransliteration,
        meaning: l10n.duaAfterMealMeaning,
        source: l10n.duaAfterMealSource,
      ),
      _DuaEntry(
        id: 'travel',
        icon: Icons.travel_explore_outlined,
        title: l10n.duaTravelTitle,
        when: l10n.duaTravelWhen,
        arabic: l10n.duaTravelArabic,
        transliteration: l10n.duaTravelTransliteration,
        meaning: l10n.duaTravelMeaning,
        source: l10n.duaTravelSource,
      ),
    ];

    final afterPrayerDuas = <_DuaEntry>[
      _DuaEntry(
        id: 'after_prayer_dhikr',
        icon: Icons.mosque_outlined,
        title: l10n.duaAfterPrayerDhikrTitle,
        when: l10n.duaAfterPrayerDhikrWhen,
        arabic: l10n.duaAfterPrayerDhikrArabic,
        transliteration: l10n.duaAfterPrayerDhikrTransliteration,
        meaning: l10n.duaAfterPrayerDhikrMeaning,
        source: l10n.duaAfterPrayerDhikrSource,
      ),
    ];

    final quranicDuas = <_DuaEntry>[
      _DuaEntry(
        id: 'rabbana_goodness',
        icon: Icons.auto_stories_outlined,
        title: l10n.duaRabbanaGoodnessTitle,
        when: l10n.duaRabbanaGoodnessWhen,
        arabic: l10n.duaRabbanaGoodnessArabic,
        transliteration: l10n.duaRabbanaGoodnessTransliteration,
        meaning: l10n.duaRabbanaGoodnessMeaning,
        source: l10n.duaRabbanaGoodnessSource,
      ),
      _DuaEntry(
        id: 'rabbana_steadfast',
        icon: Icons.favorite_outline,
        title: l10n.duaRabbanaSteadfastTitle,
        when: l10n.duaRabbanaSteadfastWhen,
        arabic: l10n.duaRabbanaSteadfastArabic,
        transliteration: l10n.duaRabbanaSteadfastTransliteration,
        meaning: l10n.duaRabbanaSteadfastMeaning,
        source: l10n.duaRabbanaSteadfastSource,
      ),
      _DuaEntry(
        id: 'rabbana_prayer',
        icon: Icons.volunteer_activism_outlined,
        title: l10n.duaRabbanaPrayerTitle,
        when: l10n.duaRabbanaPrayerWhen,
        arabic: l10n.duaRabbanaPrayerArabic,
        transliteration: l10n.duaRabbanaPrayerTransliteration,
        meaning: l10n.duaRabbanaPrayerMeaning,
        source: l10n.duaRabbanaPrayerSource,
      ),
      _DuaEntry(
        id: 'rabbana_knowledge',
        icon: Icons.lightbulb_outline,
        title: l10n.duaRabbanaKnowledgeTitle,
        when: l10n.duaRabbanaKnowledgeWhen,
        arabic: l10n.duaRabbanaKnowledgeArabic,
        transliteration: l10n.duaRabbanaKnowledgeTransliteration,
        meaning: l10n.duaRabbanaKnowledgeMeaning,
        source: l10n.duaRabbanaKnowledgeSource,
      ),
      _DuaEntry(
        id: 'rabbana_family',
        icon: Icons.family_restroom_outlined,
        title: l10n.duaRabbanaFamilyTitle,
        when: l10n.duaRabbanaFamilyWhen,
        arabic: l10n.duaRabbanaFamilyArabic,
        transliteration: l10n.duaRabbanaFamilyTransliteration,
        meaning: l10n.duaRabbanaFamilyMeaning,
        source: l10n.duaRabbanaFamilySource,
      ),
    ];

    final sections = <(_DuaCategory category, String title, List<_DuaEntry> items)>[
      (_DuaCategory.everyday, l10n.duasEverydaySection, everydayDuas),
      (_DuaCategory.afterPrayer, l10n.duasAfterPrayerSection, afterPrayerDuas),
      (_DuaCategory.quranic, l10n.duasQuranicSection, quranicDuas),
    ];

    final visibleSections = <(String title, List<_DuaEntry> items)>[];
    for (final section in sections) {
      if (_selectedCategory != _DuaCategory.all &&
          _selectedCategory != section.$1) {
        continue;
      }
      final filtered = section.$3
          .where((dua) => _matchesSearch(dua, _searchQuery))
          .toList(growable: false);
      if (filtered.isNotEmpty) {
        visibleSections.add((section.$2, filtered));
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.duasTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.menu_book_outlined,
                    color: colorScheme.onPrimaryContainer,
                    size: 28,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  l10n.duasTitle,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.duasIntro,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          TextField(
            key: const ValueKey('duasSearchField'),
            controller: _searchController,
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
            autocorrect: false,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l10n.duasSearchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.trim().isNotEmpty
                  ? IconButton(
                      key: const ValueKey('duasClearSearchButton'),
                      icon: const Icon(Icons.close),
                      tooltip: l10n.quranClearSearch,
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                    )
                  : null,
              filled: true,
              fillColor: colorScheme.surfaceContainerHighest,
              border: InputBorder.none,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: colorScheme.primary),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              ChoiceChip(
                key: const ValueKey('duasCategory_all'),
                label: Text(l10n.duasCategoryAll),
                selected: _selectedCategory == _DuaCategory.all,
                onSelected: (_) => setState(() {
                  _selectedCategory = _DuaCategory.all;
                }),
              ),
              ChoiceChip(
                key: const ValueKey('duasCategory_everyday'),
                label: Text(l10n.duasEverydaySection),
                selected: _selectedCategory == _DuaCategory.everyday,
                onSelected: (_) => setState(() {
                  _selectedCategory = _DuaCategory.everyday;
                }),
              ),
              ChoiceChip(
                key: const ValueKey('duasCategory_afterPrayer'),
                label: Text(l10n.duasAfterPrayerSection),
                selected: _selectedCategory == _DuaCategory.afterPrayer,
                onSelected: (_) => setState(() {
                  _selectedCategory = _DuaCategory.afterPrayer;
                }),
              ),
              ChoiceChip(
                key: const ValueKey('duasCategory_quranic'),
                label: Text(l10n.duasQuranicSection),
                selected: _selectedCategory == _DuaCategory.quranic,
                onSelected: (_) => setState(() {
                  _selectedCategory = _DuaCategory.quranic;
                }),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          if (visibleSections.isEmpty) ...[
            AppCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                child: Column(
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 36,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.duasNoResults,
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
          ] else ...[
            for (final section in visibleSections) ...[
              Text(
                section.$1,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ...section.$2.expand(
                (dua) => [
                  _DuaCard(
                    dua: dua,
                    onCopy: () => _copyDua(dua),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ],
          AppCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    l10n.duasRecommendationNote,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.library_books_outlined,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    l10n.guidanceSourceNote,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}

class _DuaCard extends StatelessWidget {
  final _DuaEntry dua;
  final VoidCallback onCopy;

  const _DuaCard({
    required this.dua,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return AppCard(
      padding: EdgeInsets.zero,
      child: ExpansionTile(
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            dua.icon,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(
          dua.title,
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(
            top: AppSpacing.xs,
          ),
          child: Text(
            dua.when,
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.35,
            ),
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        children: [
          const Divider(),
          const SizedBox(height: AppSpacing.sm),
          _DuaDetailSection(
            label: l10n.duaArabicLabel,
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: SelectableText(
                dua.arabic,
                textAlign: TextAlign.right,
                style: textTheme.headlineSmall?.copyWith(
                  height: 1.8,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _DuaDetailSection(
            label: l10n.duaTransliterationLabel,
            child: SelectableText(
              dua.transliteration,
              style: textTheme.bodyLarge?.copyWith(
                height: 1.55,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _DuaDetailSection(
            label: l10n.duaMeaningLabel,
            child: SelectableText(
              dua.meaning,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.55,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _DuaDetailSection(
            label: l10n.duaSourceLabel,
            child: SelectableText(
              dua.source,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: OutlinedButton.icon(
              key: ValueKey('copyDua_${dua.id}'),
              onPressed: onCopy,
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: Text(l10n.duaCopyAction),
            ),
          ),
        ],
      ),
    );
  }
}

class _DuaDetailSection extends StatelessWidget {
  final String label;
  final Widget child;

  const _DuaDetailSection({
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: textTheme.labelLarge?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        child,
      ],
    );
  }
}

class _DuaEntry {
  final String id;
  final IconData icon;
  final String title;
  final String when;
  final String arabic;
  final String transliteration;
  final String meaning;
  final String source;

  const _DuaEntry({
    required this.id,
    required this.icon,
    required this.title,
    required this.when,
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    required this.source,
  });
}
