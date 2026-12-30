import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../prayer/location/domain/data/offline_city_catalog.dart';

class CityPickerSheet extends StatefulWidget {
  final Future<bool> Function(OfflineCityEntry city) onSelect;

  const CityPickerSheet({
    super.key,
    required this.onSelect,
  });

  @override
  State<CityPickerSheet> createState() => _CityPickerSheetState();
}

class _CityPickerSheetState extends State<CityPickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _isSaving = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _selectCity(OfflineCityEntry city) async {
    if (_isSaving) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final success = await widget.onSelect(city);

    if (!mounted) {
      return;
    }

    if (success) {
      Navigator.of(context).pop(city);
      return;
    }

    setState(() {
      _isSaving = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final languageCode = l10n.localeName.split('_').first;

    final matches = OfflineCityCatalog.search(_query);
    final turkeyMatches = matches
        .where((entry) => entry.isTurkey)
        .toList(growable: false);
    final worldMatches = matches
        .where((entry) => !entry.isTurkey)
        .toList(growable: false);

    return SafeArea(
      child: FractionallySizedBox(
        heightFactor: 0.85,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            MediaQuery.viewInsetsOf(context).bottom + AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                l10n.cityPickerTitle,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                key: const ValueKey('cityPickerSearchField'),
                controller: _searchController,
                enabled: !_isSaving,
                autocorrect: false,
                textInputAction: TextInputAction.search,
                onChanged: (value) {
                  setState(() {
                    _query = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: l10n.cityPickerSearchHint,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.trim().isNotEmpty
                      ? IconButton(
                          key: const ValueKey('cityPickerClearSearch'),
                          icon: const Icon(Icons.close),
                          tooltip: l10n.quranClearSearch,
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _query = '';
                            });
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: colorScheme.surfaceContainerHighest,
                  border: InputBorder.none,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: colorScheme.primary),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              if (_isSaving)
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (matches.isEmpty)
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: Text(
                        l10n.cityPickerNoResults,
                        textAlign: TextAlign.center,
                        style: textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    children: [
                      if (turkeyMatches.isNotEmpty) ...[
                        _SectionLabel(label: l10n.cityPickerTurkeySection),
                        for (final city in turkeyMatches)
                          _CityTile(
                            city: city,
                            languageCode: languageCode,
                            onTap: () => _selectCity(city),
                          ),
                      ],
                      if (worldMatches.isNotEmpty) ...[
                        if (turkeyMatches.isNotEmpty)
                          const SizedBox(height: AppSpacing.md),
                        _SectionLabel(label: l10n.cityPickerWorldSection),
                        for (final city in worldMatches)
                          _CityTile(
                            city: city,
                            languageCode: languageCode,
                            onTap: () => _selectCity(city),
                          ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xs,
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.xs,
      ),
      child: Text(
        label,
        style: context.textTheme.labelLarge?.copyWith(
          color: context.colorScheme.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _CityTile extends StatelessWidget {
  final OfflineCityEntry city;
  final String languageCode;
  final VoidCallback onTap;

  const _CityTile({
    required this.city,
    required this.languageCode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: ValueKey('cityPickerItem_${city.id}'),
      leading: Icon(
        Icons.location_city_outlined,
        color: context.colorScheme.primary,
      ),
      title: Text(
        city.localizedName(languageCode),
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        city.formattedSubtitle(languageCode),
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
