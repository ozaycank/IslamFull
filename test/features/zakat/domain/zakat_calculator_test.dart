import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/features/zakat/domain/zakat_calculator.dart';

void main() {
  group('ZakatCalculator', () {
    test('returns zero zakat and accurate shortfall when wealth is below nisab',
        () {
      // Gold price = 3000 -> Nisab = 80.18 * 3000 = 240,540
      final result = ZakatCalculator.calculate(
        goldPricePerGram: 3000,
        cash: 200000,
        lunarYearConfirmed: true,
      );

      expect(result.nisabThreshold, closeTo(240540.0, 0.01));
      expect(result.netWealth, closeTo(200000.0, 0.01));
      expect(result.meetsNisab, isFalse);
      expect(result.isPayable, isFalse);
      expect(result.zakatDue, 0.0);
      expect(result.nisabShortfall, closeTo(40540.0, 0.01));
    });

    test('calculates exact 2.5% (1/40) when net wealth equals or exceeds nisab',
        () {
      final exactBoundary = ZakatCalculator.calculate(
        goldPricePerGram: 1000,
        goldGrams: 80.18,
        lunarYearConfirmed: true,
      );

      expect(exactBoundary.meetsNisab, isTrue);
      expect(exactBoundary.isPayable, isTrue);
      expect(exactBoundary.nisabShortfall, 0.0);
      expect(exactBoundary.zakatDue, closeTo(80180.0 / 40.0, 0.001));

      final aboveNisab = ZakatCalculator.calculate(
        goldPricePerGram: 3000,
        cash: 400000,
        lunarYearConfirmed: true,
      );
      expect(aboveNisab.meetsNisab, isTrue);
      expect(aboveNisab.zakatDue, closeTo(10000.0, 0.001));
    });

    test('subtracts deductible debts across multiple asset categories', () {
      // Cash 150,000 + Gold (50g * 3,000 = 150,000) + Trade 100,000 + Receivables 50,000 = 450,000
      // Debts = 150,000 -> Net = 300,000 >= 240,540 -> Zakat = 7,500
      final result = ZakatCalculator.calculate(
        goldPricePerGram: 3000,
        cash: 150000,
        goldGrams: 50,
        tradeGoods: 100000,
        receivables: 50000,
        debts: 150000,
        lunarYearConfirmed: true,
      );

      expect(result.goldValue, closeTo(150000.0, 0.01));
      expect(result.grossAssets, closeTo(450000.0, 0.01));
      expect(result.deductibleDebts, closeTo(150000.0, 0.01));
      expect(result.netWealth, closeTo(300000.0, 0.01));
      expect(result.meetsNisab, isTrue);
      expect(result.zakatDue, closeTo(7500.0, 0.001));
    });

    test('clamps net wealth to zero when debts exceed gross assets', () {
      final result = ZakatCalculator.calculate(
        goldPricePerGram: 3000,
        cash: 50000,
        debts: 200000,
        lunarYearConfirmed: true,
      );

      expect(result.netWealth, 0.0);
      expect(result.meetsNisab, isFalse);
      expect(result.zakatDue, 0.0);
    });

    test('handles zero, negative, NaN, and very large amounts safely', () {
      final negativeInputs = ZakatCalculator.calculate(
        goldPricePerGram: 3000,
        cash: -50000,
        goldGrams: -10,
        tradeGoods: double.nan,
        debts: -100,
        lunarYearConfirmed: true,
      );
      expect(negativeInputs.grossAssets, 0.0);
      expect(negativeInputs.netWealth, 0.0);
      expect(negativeInputs.zakatDue, 0.0);

      final hugeWealth = ZakatCalculator.calculate(
        goldPricePerGram: 3500,
        cash: 500000000, // 500 Million
        lunarYearConfirmed: true,
      );
      expect(hugeWealth.meetsNisab, isTrue);
      expect(hugeWealth.zakatDue, closeTo(12500000.0, 0.01));
    });

    test('parses Turkish comma and international dot decimals cleanly', () {
      expect(ZakatCalculator.parseAmount('3250,75'), closeTo(3250.75, 0.001));
      expect(ZakatCalculator.parseAmount('3250.75'), closeTo(3250.75, 0.001));
      expect(ZakatCalculator.parseAmount(' -42 '), 0.0);
      expect(ZakatCalculator.parseAmount('abc'), 0.0);
      expect(ZakatCalculator.parseAmount(''), 0.0);
    });
  });
}
