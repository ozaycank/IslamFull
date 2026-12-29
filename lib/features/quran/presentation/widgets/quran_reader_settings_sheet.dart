import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../application/providers/quran_reader_settings_provider.dart';

class QuranReaderSettingsSheet extends ConsumerWidget {
  const QuranReaderSettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isArabicLocale = Localizations.localeOf(context).languageCode == 'ar';

    final state = ref.watch(quranReaderSettingsNotifierProvider);
    final notifier = ref.read(quranReaderSettingsNotifierProvider.notifier);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: AppSpacing.xl),
              decoration: BoxDecoration(
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              l10n.quranReaderSettings,
              style:
                  textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.xxl),
            _FontSizeRow(
              label: l10n.quranTextSize,
              value: state.settings.arabicFontSize.toInt(),
              decreaseKey: const ValueKey('decreaseArabicFontSize'),
              increaseKey: const ValueKey('increaseArabicFontSize'),
              onDecrease: notifier.decreaseFontSize,
              onIncrease: notifier.increaseFontSize,
            ),
            if (!isArabicLocale) ...[
              const SizedBox(height: AppSpacing.md),
              _FontSizeRow(
                label: l10n.quranTranslationTextSize,
                value: state.settings.translationFontSize.toInt(),
                decreaseKey: const ValueKey('decreaseTranslationFontSize'),
                increaseKey: const ValueKey('increaseTranslationFontSize'),
                onDecrease: notifier.decreaseTranslationFontSize,
                onIncrease: notifier.increaseTranslationFontSize,
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            SwitchListTile(
              title: Text(
                l10n.quranShowTranslation,
                style: textTheme.titleMedium,
              ),
              value: state.settings.showTranslation,
              contentPadding: EdgeInsets.zero,
              onChanged: (val) => notifier.toggleTranslation(val),
            ),
            const SizedBox(height: AppSpacing.xl),
            TextButton(
              onPressed: () {
                notifier.resetSettings();
                Navigator.of(context).pop();
              },
              child: Text(
                l10n.quranResetDefault,
                style: TextStyle(color: colorScheme.error),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FontSizeRow extends StatelessWidget {
  final String label;
  final int value;
  final Key decreaseKey;
  final Key increaseKey;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  const _FontSizeRow({
    required this.label,
    required this.value,
    required this.decreaseKey,
    required this.increaseKey,
    required this.onDecrease,
    required this.onIncrease,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: textTheme.titleMedium,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              key: decreaseKey,
              icon: const Icon(Icons.remove_circle_outline),
              color: colorScheme.primary,
              onPressed: onDecrease,
            ),
            Container(
              width: 48,
              alignment: Alignment.center,
              child: Text(
                value.toString(),
                style:
                    textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            IconButton(
              key: increaseKey,
              icon: const Icon(Icons.add_circle_outline),
              color: colorScheme.primary,
              onPressed: onIncrease,
            ),
          ],
        ),
      ],
    );
  }
}
