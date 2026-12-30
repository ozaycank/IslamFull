import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../domain/zakat_calculator.dart';
import '../utils/zakat_amount_formatter.dart';

/// Provides a general zakat calculation estimate based on the user's inputs.
///
/// The calculator uses the 80.18 g gold nisab reference and the general
/// guidance published by the Presidency of Religious Affairs. It does not
/// replace an individual religious ruling.
class ZakatCalculatorScreen extends StatefulWidget {
  const ZakatCalculatorScreen({super.key});

  @override
  State<ZakatCalculatorScreen> createState() => _ZakatCalculatorScreenState();
}

class _ZakatCalculatorScreenState extends State<ZakatCalculatorScreen> {
  final _formKey = GlobalKey<FormState>();

  final _goldPriceController = TextEditingController();
  final _cashController = TextEditingController();
  final _goldGramsController = TextEditingController();
  final _tradeGoodsController = TextEditingController();
  final _receivablesController = TextEditingController();
  final _debtsController = TextEditingController();

  bool _lunarYearConfirmed = false;
  ZakatCalculationResult? _result;

  @override
  void dispose() {
    _goldPriceController.dispose();
    _cashController.dispose();
    _goldGramsController.dispose();
    _tradeGoodsController.dispose();
    _receivablesController.dispose();
    _debtsController.dispose();
    super.dispose();
  }

  void _onInputChanged(String _) {
    if (_result != null) {
      setState(() {
        _result = null;
      });
    } else {
      // Rebuild to keep the live gold nisab preview in sync.
      setState(() {});
    }
  }

  void _resetForm() {
    FocusScope.of(context).unfocus();
    _goldPriceController.clear();
    _cashController.clear();
    _goldGramsController.clear();
    _tradeGoodsController.clear();
    _receivablesController.clear();
    _debtsController.clear();
    _formKey.currentState?.reset();
    setState(() {
      _lunarYearConfirmed = false;
      _result = null;
    });
  }

  void _calculateZakat() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final result = ZakatCalculator.calculate(
      goldPricePerGram: ZakatCalculator.parseAmount(_goldPriceController.text),
      cash: ZakatCalculator.parseAmount(_cashController.text),
      goldGrams: ZakatCalculator.parseAmount(_goldGramsController.text),
      tradeGoods: ZakatCalculator.parseAmount(_tradeGoodsController.text),
      receivables: ZakatCalculator.parseAmount(_receivablesController.text),
      debts: ZakatCalculator.parseAmount(_debtsController.text),
      lunarYearConfirmed: _lunarYearConfirmed,
    );

    setState(() {
      _result = result;
    });
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    String? helperText,
    bool requiresPositiveValue = false,
  }) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppSpacing.md,
      ),
      child: TextFormField(
        controller: controller,
        onChanged: _onInputChanged,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        inputFormatters: [
          LengthLimitingTextInputFormatter(15),
          FilteringTextInputFormatter.allow(
            RegExp(r'^\d+[\.,]?\d*'),
          ),
        ],
        decoration: InputDecoration(
          labelText: label,
          helperText: helperText,
          helperMaxLines: 3,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: context.colorScheme.surface,
        ),
        validator: (value) {
          if (!requiresPositiveValue) {
            return null;
          }

          if (value == null || value.trim().isEmpty) {
            return l10n.zakatGoldPriceRequired;
          }

          final parsed = double.tryParse(
            value.trim().replaceAll(',', '.'),
          );

          if (parsed == null || !parsed.isFinite || parsed <= 0) {
            return l10n.zakatGoldPricePositive;
          }

          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    final liveGoldPrice = ZakatCalculator.parseAmount(
      _goldPriceController.text,
    );
    final liveNisab = liveGoldPrice > 0
        ? liveGoldPrice * ZakatCalculator.goldNisabGrams
        : 0.0;
    final hasAnyInput = _goldPriceController.text.isNotEmpty ||
        _cashController.text.isNotEmpty ||
        _goldGramsController.text.isNotEmpty ||
        _tradeGoodsController.text.isNotEmpty ||
        _receivablesController.text.isNotEmpty ||
        _debtsController.text.isNotEmpty ||
        _lunarYearConfirmed ||
        _result != null;

    final result = _result;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.zakatTitle),
        elevation: 0,
        actions: [
          if (hasAnyInput)
            TextButton(
              key: const ValueKey('zakatResetButton'),
              onPressed: _resetForm,
              child: Text(l10n.zakatResetButton),
            ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(
                  AppSpacing.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppCard(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(
                            width: AppSpacing.md,
                          ),
                          Expanded(
                            child: Text(
                              l10n.zakatDiyanetNote,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: AppSpacing.xl,
                    ),
                    SectionHeader(
                      title: l10n.zakatLunarYearTitle,
                    ),
                    const SizedBox(
                      height: AppSpacing.sm,
                    ),
                    AppCard(
                      padding: EdgeInsets.zero,
                      child: CheckboxListTile(
                        value: _lunarYearConfirmed,
                        onChanged: (value) {
                          setState(() {
                            _lunarYearConfirmed = value ?? false;
                            _result = null;
                          });
                        },
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          l10n.zakatLunarYearConfirmed,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(
                            top: AppSpacing.xs,
                          ),
                          child: Text(
                            l10n.zakatLunarYearDesc,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: AppSpacing.xl,
                    ),
                    _buildInputField(
                      label: '${l10n.zakatGoldPriceLabel} *',
                      controller: _goldPriceController,
                      requiresPositiveValue: true,
                    ),
                    if (liveNisab > 0)
                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.md,
                        ),
                        child: Container(
                          key: const ValueKey('zakatLiveNisabHint'),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.sm,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer
                                .withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            l10n.zakatNisabLiveHint(
                              ZakatAmountFormatter.format(
                                liveNisab,
                                locale: locale,
                              ),
                            ),
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(
                      height: AppSpacing.md,
                    ),
                    SectionHeader(
                      title: l10n.zakatAssetsGroup,
                    ),
                    AppCard(
                      child: Column(
                        children: [
                          _buildInputField(
                            label: l10n.zakatCashLabel,
                            controller: _cashController,
                          ),
                          _buildInputField(
                            label: l10n.zakatGoldGramsLabel,
                            controller: _goldGramsController,
                          ),
                          _buildInputField(
                            label: l10n.zakatTradeGoodsLabel,
                            controller: _tradeGoodsController,
                          ),
                          _buildInputField(
                            label: l10n.zakatReceivablesLabel,
                            controller: _receivablesController,
                            helperText: l10n.zakatReceivablesHelp,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: AppSpacing.lg,
                    ),
                    SectionHeader(
                      title: l10n.zakatDebtsGroup,
                    ),
                    AppCard(
                      child: _buildInputField(
                        label: l10n.zakatDebtsLabel,
                        controller: _debtsController,
                        helperText: l10n.zakatDebtsHelp,
                      ),
                    ),
                    const SizedBox(
                      height: AppSpacing.xl,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: PrimaryButton(
                        text: l10n.zakatCalculateButton,
                        icon: Icons.calculate_outlined,
                        onPressed: _calculateZakat,
                      ),
                    ),
                    const SizedBox(
                      height: AppSpacing.xl,
                    ),
                    if (result != null) ...[
                      SectionHeader(
                        title: l10n.zakatResultTitle,
                      ),
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.zakatBreakdownTitle,
                              style: textTheme.labelLarge?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            _ResultRow(
                              label: l10n.zakatGrossAssets,
                              value: ZakatAmountFormatter.format(
                                result.grossAssets,
                                locale: locale,
                              ),
                              subtle: true,
                            ),
                            if (result.goldValue > 0)
                              _ResultRow(
                                label:
                                    '  • ${l10n.zakatGoldValueRow} (${result.goldGrams} g)',
                                value: ZakatAmountFormatter.format(
                                  result.goldValue,
                                  locale: locale,
                                ),
                                subtle: true,
                              ),
                            if (result.deductibleDebts > 0)
                              _ResultRow(
                                label: l10n.zakatDeductedDebts,
                                value: '− ${ZakatAmountFormatter.format(
                                  result.deductibleDebts,
                                  locale: locale,
                                )}',
                                subtle: true,
                              ),
                            const Divider(),
                            _ResultRow(
                              label: l10n.zakatTotalWealth,
                              value: ZakatAmountFormatter.format(
                                result.netWealth,
                                locale: locale,
                              ),
                            ),
                            const Divider(),
                            _ResultRow(
                              label: l10n.zakatNisabAmount,
                              value: ZakatAmountFormatter.format(
                                result.nisabThreshold,
                                locale: locale,
                              ),
                            ),
                            const Divider(
                              thickness: 2,
                            ),
                            if (result.isPayable)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacing.sm,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.zakatRequiredAmount,
                                      style: textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: AppSpacing.xs,
                                    ),
                                    Text(
                                      ZakatAmountFormatter.format(
                                        result.zakatDue,
                                        locale: locale,
                                      ),
                                      style: textTheme.headlineMedium?.copyWith(
                                        color: colorScheme.primary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: AppSpacing.xs,
                                    ),
                                    Text(
                                      l10n.zakatAppliedRate,
                                      style: textTheme.labelMedium?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            else if (result.meetsNisab)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacing.sm,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      size: 20,
                                      color: colorScheme.primary,
                                    ),
                                    const SizedBox(
                                      width: AppSpacing.sm,
                                    ),
                                    Expanded(
                                      child: Text(
                                        l10n.zakatLunarYearNotConfirmed,
                                        style: textTheme.bodyLarge?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                          height: 1.45,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            else
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacing.sm,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.zakatNotRequired,
                                      style: textTheme.bodyLarge?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                        height: 1.45,
                                      ),
                                    ),
                                    if (result.nisabShortfall > 0) ...[
                                      const SizedBox(height: AppSpacing.xs),
                                      Text(
                                        l10n.zakatNisabShortfall(
                                          ZakatAmountFormatter.format(
                                            result.nisabShortfall,
                                            locale: locale,
                                          ),
                                        ),
                                        style: textTheme.bodyMedium?.copyWith(
                                          color: colorScheme.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            const SizedBox(
                              height: AppSpacing.md,
                            ),
                            const Divider(),
                            const SizedBox(
                              height: AppSpacing.sm,
                            ),
                            Text(
                              l10n.zakatEstimateNote,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: AppSpacing.xxl,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String value;
  final bool subtle;

  const _ResultRow({
    required this.label,
    required this.value,
    this.subtle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(
            width: AppSpacing.md,
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: (subtle
                      ? context.textTheme.bodyMedium
                      : context.textTheme.titleMedium)
                  ?.copyWith(
                fontWeight: subtle ? FontWeight.w600 : FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
