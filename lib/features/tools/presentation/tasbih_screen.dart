import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../menu/application/preferences_provider.dart';
import '../application/tasbih_provider.dart';
import 'widgets/physical_tasbih_view.dart';
import 'widgets/salavat_counter_view.dart';

enum _DigitalCounterMode {
  dhikr,
  salavat,
}

class TasbihScreen extends ConsumerStatefulWidget {
  const TasbihScreen({super.key});

  @override
  ConsumerState<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends ConsumerState<TasbihScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final GlobalKey<PhysicalTasbihViewState> _physicalKey =
      GlobalKey<PhysicalTasbihViewState>();

  _DigitalCounterMode _digitalMode = _DigitalCounterMode.dhikr;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(_handleTabChanged);
  }

  void _handleTabChanged() {
    if (!mounted) {
      return;
    }
    setState(() {});
  }

  @override
  void dispose() {
    _tabController
      ..removeListener(_handleTabChanged)
      ..dispose();
    super.dispose();
  }

  void _incrementDigital() {
    final completedRound =
        ref.read(tasbihNotifierProvider.notifier).increment();

    final useHaptic = ref.read(hapticFeedbackProvider);

    if (useHaptic) {
      if (completedRound) {
        HapticFeedback.heavyImpact();
      } else {
        HapticFeedback.lightImpact();
      }
    }
  }

  void _decrementDigital() {
    ref.read(tasbihNotifierProvider.notifier).decrement();
    if (ref.read(hapticFeedbackProvider)) {
      HapticFeedback.selectionClick();
    }
  }

  void _resetActiveTab() {
    if (_tabController.index == 0 &&
        _digitalMode == _DigitalCounterMode.salavat) {
      confirmResetSalavatSession(context, ref);
      return;
    }

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.tasbihReset),
        content: Text(context.l10n.tasbihResetConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              MaterialLocalizations.of(context).cancelButtonLabel,
            ),
          ),
          FilledButton(
            onPressed: () {
              if (_tabController.index == 0) {
                ref.read(tasbihNotifierProvider.notifier).resetCurrent();
              } else {
                _physicalKey.currentState?.resetBeads();
              }
              Navigator.of(dialogContext).pop();
            },
            child: Text(context.l10n.tasbihReset),
          ),
        ],
      ),
    );
  }

  String _presetLabel(AppLocalizations l10n, TasbihPreset preset) {
    return switch (preset) {
      TasbihPreset.free => l10n.tasbihPresetFree,
      TasbihPreset.subhanallah => l10n.tasbihPresetSubhanallah,
      TasbihPreset.alhamdulillah => l10n.tasbihPresetAlhamdulillah,
      TasbihPreset.allahuAkbar => l10n.tasbihPresetAllahuAkbar,
      TasbihPreset.tahlil => l10n.tasbihPresetTahlil,
      TasbihPreset.istighfar => l10n.tasbihPresetIstighfar,
    };
  }

  String? _presetArabic(TasbihPreset preset) {
    return switch (preset) {
      TasbihPreset.free => null,
      TasbihPreset.subhanallah => 'سُبْحَانَ اللَّهِ',
      TasbihPreset.alhamdulillah => 'الْحَمْدُ لِلَّهِ',
      TasbihPreset.allahuAkbar => 'اللَّهُ أَكْبَرُ',
      TasbihPreset.tahlil => 'لَا إِلٰهَ إِلَّا اللَّهُ',
      TasbihPreset.istighfar => 'أَسْتَغْفِرُ اللَّهَ',
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final l10n = context.l10n;
    final isSalavatActive = _tabController.index == 0 &&
        _digitalMode == _DigitalCounterMode.salavat;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tasbihTitle),
        actions: [
          if (isSalavatActive)
            IconButton(
              key: const ValueKey('salavatAppBarSettingsButton'),
              icon: const Icon(Icons.tune_rounded),
              onPressed: () => showSalavatSettingsSheet(context, ref),
              tooltip: l10n.salavatSettingsTitle,
            ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetActiveTab,
            tooltip: l10n.tasbihReset,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: colorScheme.primary,
          unselectedLabelColor: colorScheme.onSurfaceVariant,
          indicatorColor: colorScheme.primary,
          tabs: [
            Tab(text: l10n.tasbihDigitalTab),
            Tab(text: l10n.tasbihPhysicalTab),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _buildDigitalTab(context, l10n, colorScheme),
          PhysicalTasbihView(key: _physicalKey),
        ],
      ),
    );
  }

  Widget _buildDigitalTab(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colorScheme,
  ) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final circleSize =
              (constraints.maxWidth - (AppSpacing.xl * 2)).clamp(176.0, 250.0);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 640,
                  minHeight: (constraints.maxHeight - (AppSpacing.lg * 2))
                      .clamp(0.0, double.infinity),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SegmentedButton<_DigitalCounterMode>(
                      key: const ValueKey('tasbihDigitalModeSwitcher'),
                      showSelectedIcon: false,
                      segments: [
                        ButtonSegment<_DigitalCounterMode>(
                          value: _DigitalCounterMode.dhikr,
                          label: Text(
                            l10n.tasbihModeDhikr,
                            key: const ValueKey('tasbihModeDhikr'),
                          ),
                          icon: const Icon(Icons.fingerprint_rounded, size: 18),
                        ),
                        ButtonSegment<_DigitalCounterMode>(
                          value: _DigitalCounterMode.salavat,
                          label: Text(
                            l10n.tasbihModeSalavat,
                            key: const ValueKey('tasbihModeSalavat'),
                          ),
                          icon: const Icon(
                            Icons.auto_awesome_rounded,
                            size: 18,
                          ),
                        ),
                      ],
                      selected: <_DigitalCounterMode>{_digitalMode},
                      onSelectionChanged: (selection) {
                        if (selection.isEmpty) {
                          return;
                        }
                        setState(() {
                          _digitalMode = selection.first;
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    if (_digitalMode == _DigitalCounterMode.salavat)
                      const SalavatCounterView()
                    else
                      _buildDhikrCounterBody(
                        context,
                        l10n,
                        colorScheme,
                        circleSize,
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDhikrCounterBody(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colorScheme,
    double circleSize,
  ) {
    final tasbihState = ref.watch(tasbihNotifierProvider);
    final tasbihNotifier = ref.read(tasbihNotifierProvider.notifier);
    final arabicPhrase = _presetArabic(tasbihState.preset);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: [
            for (final preset in TasbihPreset.values)
              ChoiceChip(
                key: ValueKey('tasbihPreset_${preset.name}'),
                label: Text(_presetLabel(l10n, preset)),
                selected: tasbihState.preset == preset,
                onSelected: (_) => tasbihNotifier.selectPreset(preset),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: [
            Text(
              '${l10n.tasbihTargetLabel}:',
              style: context.textTheme.labelLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            for (final target in kTasbihTargets)
              ChoiceChip(
                key: ValueKey('tasbihTarget_$target'),
                label: Text('$target'),
                selected: tasbihState.target == target,
                onSelected: (_) => tasbihNotifier.setTarget(target),
              ),
          ],
        ),
        if (arabicPhrase != null) ...[
          const SizedBox(height: AppSpacing.md),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              arabicPhrase,
              textAlign: TextAlign.center,
              style: context.textTheme.headlineSmall?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.tasbihGoal(tasbihState.target),
          style: context.textTheme.titleMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.lg),
        Center(
          child: Semantics(
            button: true,
            liveRegion: true,
            label: l10n.tasbihTapToCount,
            value: '${tasbihState.currentRoundCount} / ${tasbihState.target}',
            onTap: _incrementDigital,
            child: GestureDetector(
              key: const ValueKey('tasbihTapCircle'),
              onTap: _incrementDigital,
              child: SizedBox(
                width: circleSize,
                height: circleSize,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: circleSize,
                      height: circleSize,
                      child: CircularProgressIndicator(
                        value: tasbihState.roundProgress,
                        strokeWidth: 8,
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.16),
                      ),
                    ),
                    Container(
                      width: circleSize - 18,
                      height: circleSize - 18,
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colorScheme.primaryContainer,
                        boxShadow: [
                          BoxShadow(
                            color: colorScheme.shadow.withValues(alpha: 0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            tasbihState.currentRoundCount.toString(),
                            style: context.textTheme.displayLarge?.copyWith(
                              fontSize: 76,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.xs,
          children: [
            Chip(
              avatar: Icon(
                Icons.repeat_rounded,
                size: 16,
                color: colorScheme.primary,
              ),
              label: Text(
                l10n.tasbihRoundsCompleted(
                  tasbihState.completedRounds,
                ),
              ),
            ),
            Chip(
              label: Text(
                l10n.tasbihTotalCount(tasbihState.totalCount),
              ),
            ),
            IconButton.outlined(
              key: const ValueKey('tasbihDecrementButton'),
              onPressed: tasbihState.totalCount > 0 ? _decrementDigital : null,
              tooltip: l10n.tasbihDecrementTooltip,
              icon: const Icon(Icons.remove),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          l10n.tasbihTapToCount,
          style: context.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
