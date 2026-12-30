import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../prayer/location/domain/data/offline_city_catalog.dart';
import '../../../quran/domain/services/quran_search_service.dart';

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
  OfflineCityEntry? _selectedProvince;
  bool _isSaving = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openProvince(OfflineCityEntry province) {
    _searchController.clear();
    setState(() {
      _selectedProvince = province;
      _query = '';
    });
  }

  void _backToProvinces() {
    _searchController.clear();
    setState(() {
      _selectedProvince = null;
      _query = '';
    });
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

  bool _matchesProvinceCenterQuery(
    String query,
    OfflineCityEntry province,
    String centerLabel,
  ) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return true;
    }
    if (QuranSearchService.containsArabicScript(trimmed)) {
      final norm = QuranSearchService.normalizeArabic(trimmed);
      if (norm.isEmpty) {
        return true;
      }
      return QuranSearchService.normalizeArabic(centerLabel).contains(norm) ||
          (province.nameAr != null &&
              QuranSearchService.normalizeArabic(province.nameAr!)
                  .contains(norm));
    }
    final norm = QuranSearchService.normalizeLatin(trimmed);
    if (norm.isEmpty) {
      return true;
    }
    return QuranSearchService.normalizeLatin(centerLabel).contains(norm) ||
        QuranSearchService.normalizeLatin(province.name).contains(norm) ||
        'merkez'.contains(norm);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final languageCode = l10n.localeName.split('_').first;
    final province = _selectedProvince;

    final List<_PickerRow> rows;
    if (province != null) {
      final allDistricts =
          OfflineCityCatalog.districtsForProvince(province.name);
      final matchedDistricts = _query.trim().isEmpty
          ? allDistricts
          : OfflineCityCatalog.search(_query, source: allDistricts);
      final showCenter = _matchesProvinceCenterQuery(
        _query,
        province,
        l10n.cityPickerProvinceCenter,
      );

      rows = <_PickerRow>[
        if (showCenter) _PickerRow.provinceCenter(province),
        if (matchedDistricts.isNotEmpty)
          _PickerRow.section(l10n.cityPickerDistrictsSection),
        for (final district in matchedDistricts) _PickerRow.district(district),
      ];
    } else if (_query.trim().isEmpty) {
      rows = <_PickerRow>[
        _PickerRow.section(l10n.cityPickerTurkeySection),
        for (final item in OfflineCityCatalog.turkeyProvinces)
          _PickerRow.province(item),
        _PickerRow.section(l10n.cityPickerWorldSection),
        for (final city in OfflineCityCatalog.worldCities)
          _PickerRow.worldCity(city),
      ];
    } else {
      final matches = OfflineCityCatalog.search(_query);
      final turkeyMatches =
          matches.where((entry) => entry.isTurkey).toList(growable: false);
      final worldMatches =
          matches.where((entry) => !entry.isTurkey).toList(growable: false);

      rows = <_PickerRow>[
        if (turkeyMatches.isNotEmpty) ...[
          _PickerRow.section(l10n.cityPickerTurkeySection),
          for (final item in turkeyMatches)
            item.isTurkeyProvince
                ? _PickerRow.province(item)
                : _PickerRow.district(item),
        ],
        if (worldMatches.isNotEmpty) ...[
          _PickerRow.section(l10n.cityPickerWorldSection),
          for (final city in worldMatches) _PickerRow.worldCity(city),
        ],
      ];
    }

    final searchHint = province != null
        ? l10n.cityPickerDistrictSearchHint(
            province.localizedName(languageCode),
          )
        : l10n.cityPickerSearchHint;

    return PopScope(
      canPop: province == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _selectedProvince != null && !_isSaving) {
          _backToProvinces();
        }
      },
      child: SafeArea(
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
                      color:
                          colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Row(
                  children: [
                    if (province != null) ...[
                      IconButton(
                        key: const ValueKey('cityPickerBackButton'),
                        icon: const Icon(Icons.arrow_back),
                        tooltip: l10n.cityPickerBackToProvinces,
                        onPressed: _isSaving ? null : _backToProvinces,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                    ],
                    Expanded(
                      child: Text(
                        province != null
                            ? province.localizedName(languageCode)
                            : l10n.cityPickerTitle,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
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
                    hintText: searchHint,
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
                else if (rows.isEmpty)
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
                    child: ListView.builder(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      itemCount: rows.length,
                      itemBuilder: (context, index) {
                        final row = rows[index];
                        switch (row.kind) {
                          case _PickerRowKind.section:
                            return _SectionLabel(label: row.sectionLabel!);
                          case _PickerRowKind.province:
                            final item = row.entry!;
                            final districtCount =
                                OfflineCityCatalog.districtsForProvince(
                                      item.name,
                                    ).length +
                                    (item.hasMerkezDistrict ? 1 : 0);
                            return _CityTile(
                              tileKey: ValueKey('cityPickerItem_${item.id}'),
                              icon: Icons.location_city_outlined,
                              title: item.localizedName(languageCode),
                              subtitle:
                                  l10n.cityPickerDistrictCount(districtCount),
                              onTap: () => _openProvince(item),
                            );
                          case _PickerRowKind.provinceCenter:
                            final item = row.entry!;
                            return _CityTile(
                              tileKey: ValueKey(
                                'cityPickerProvinceCenter_${item.id}',
                              ),
                              icon: Icons.my_location_outlined,
                              title: l10n.cityPickerProvinceCenter,
                              subtitle: '${item.localizedName(languageCode)}, '
                                  '${item.localizedCountry(languageCode)}',
                              onTap: () => _selectCity(item),
                            );
                          case _PickerRowKind.district:
                            final item = row.entry!;
                            return _CityTile(
                              tileKey: ValueKey('cityPickerItem_${item.id}'),
                              icon: Icons.place_outlined,
                              title: item.localizedName(languageCode),
                              subtitle: item.formattedSubtitle(languageCode),
                              onTap: () => _selectCity(item),
                            );
                          case _PickerRowKind.worldCity:
                            final item = row.entry!;
                            return _CityTile(
                              tileKey: ValueKey('cityPickerItem_${item.id}'),
                              icon: Icons.public_outlined,
                              title: item.localizedName(languageCode),
                              subtitle: item.formattedSubtitle(languageCode),
                              onTap: () => _selectCity(item),
                            );
                        }
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum _PickerRowKind {
  section,
  province,
  provinceCenter,
  district,
  worldCity,
}

class _PickerRow {
  final _PickerRowKind kind;
  final String? sectionLabel;
  final OfflineCityEntry? entry;

  const _PickerRow._({
    required this.kind,
    this.sectionLabel,
    this.entry,
  });

  const _PickerRow.section(String label)
      : this._(kind: _PickerRowKind.section, sectionLabel: label);

  const _PickerRow.province(OfflineCityEntry entry)
      : this._(kind: _PickerRowKind.province, entry: entry);

  const _PickerRow.provinceCenter(OfflineCityEntry entry)
      : this._(kind: _PickerRowKind.provinceCenter, entry: entry);

  const _PickerRow.district(OfflineCityEntry entry)
      : this._(kind: _PickerRowKind.district, entry: entry);

  const _PickerRow.worldCity(OfflineCityEntry entry)
      : this._(kind: _PickerRowKind.worldCity, entry: entry);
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
  final Key tileKey;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _CityTile({
    required this.tileKey,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: tileKey,
      leading: Icon(
        icon,
        color: context.colorScheme.primary,
      ),
      title: Text(
        title,
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
