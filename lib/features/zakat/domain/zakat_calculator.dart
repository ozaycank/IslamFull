/// Pure zakat calculation engine using the 80.18 g gold nisab reference
/// published by the Presidency of Religious Affairs (Diyanet İşleri Başkanlığı)
/// and the standard 1/40 (2.5%) lunar-year rate.
class ZakatCalculationResult {
  final double goldPricePerGram;
  final double cash;
  final double goldGrams;
  final double goldValue;
  final double tradeGoods;
  final double receivables;
  final double grossAssets;
  final double deductibleDebts;
  final double netWealth;
  final double nisabThreshold;
  final bool lunarYearConfirmed;
  final double zakatDue;

  const ZakatCalculationResult({
    required this.goldPricePerGram,
    required this.cash,
    required this.goldGrams,
    required this.goldValue,
    required this.tradeGoods,
    required this.receivables,
    required this.grossAssets,
    required this.deductibleDebts,
    required this.netWealth,
    required this.nisabThreshold,
    required this.lunarYearConfirmed,
    required this.zakatDue,
  });

  bool get meetsNisab =>
      nisabThreshold > 0 && netWealth >= nisabThreshold && netWealth > 0;

  bool get isPayable => meetsNisab && lunarYearConfirmed;

  double get nisabShortfall {
    if (meetsNisab || nisabThreshold <= 0) {
      return 0.0;
    }
    final diff = nisabThreshold - netWealth;
    return diff.isFinite && diff > 0 ? diff : 0.0;
  }
}

class ZakatCalculator {
  const ZakatCalculator._();

  /// Gold nisab weight in grams (20 mithqal × 4.009 g) per Diyanet İşleri
  /// Başkanlığı Din İşleri Yüksek Kurulu guidance.
  static const double goldNisabGrams = 80.18;

  /// Standard lunar-year zakat rate (2.5% = 1/40).
  static const double zakatDivisor = 40.0;

  static double parseAmount(String raw) {
    final cleaned = raw.trim().replaceAll(' ', '').replaceAll(',', '.');
    if (cleaned.isEmpty) {
      return 0.0;
    }
    final parsed = double.tryParse(cleaned);
    if (parsed == null || !parsed.isFinite || parsed < 0) {
      return 0.0;
    }
    return parsed;
  }

  static double sanitizeNonNegative(double value) {
    if (!value.isFinite || value < 0) {
      return 0.0;
    }
    return value;
  }

  static ZakatCalculationResult calculate({
    required double goldPricePerGram,
    double cash = 0.0,
    double goldGrams = 0.0,
    double tradeGoods = 0.0,
    double receivables = 0.0,
    double debts = 0.0,
    bool lunarYearConfirmed = false,
  }) {
    final safeGoldPrice = sanitizeNonNegative(goldPricePerGram);
    final safeCash = sanitizeNonNegative(cash);
    final safeGoldGrams = sanitizeNonNegative(goldGrams);
    final safeTradeGoods = sanitizeNonNegative(tradeGoods);
    final safeReceivables = sanitizeNonNegative(receivables);
    final safeDebts = sanitizeNonNegative(debts);

    final rawGoldValue = safeGoldGrams * safeGoldPrice;
    final goldValue = rawGoldValue.isFinite ? rawGoldValue : 0.0;

    final rawGross = safeCash + goldValue + safeTradeGoods + safeReceivables;
    final grossAssets = rawGross.isFinite ? rawGross : 0.0;

    final rawNet = grossAssets - safeDebts;
    final netWealth = rawNet.isFinite && rawNet > 0 ? rawNet : 0.0;

    final rawNisab = goldNisabGrams * safeGoldPrice;
    final nisabThreshold = rawNisab.isFinite ? rawNisab : 0.0;

    final meetsNisab =
        nisabThreshold > 0 && netWealth >= nisabThreshold && netWealth > 0;
    final zakatDue =
        (meetsNisab && lunarYearConfirmed) ? netWealth / zakatDivisor : 0.0;

    return ZakatCalculationResult(
      goldPricePerGram: safeGoldPrice,
      cash: safeCash,
      goldGrams: safeGoldGrams,
      goldValue: goldValue,
      tradeGoods: safeTradeGoods,
      receivables: safeReceivables,
      grossAssets: grossAssets,
      deductibleDebts: safeDebts,
      netWealth: netWealth,
      nisabThreshold: nisabThreshold,
      lunarYearConfirmed: lunarYearConfirmed,
      zakatDue: zakatDue,
    );
  }
}
