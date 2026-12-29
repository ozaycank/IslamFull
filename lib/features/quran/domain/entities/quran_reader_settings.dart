import 'quran_reader_config.dart';

class QuranReaderSettings {
  final double arabicFontSize;
  final double translationFontSize;
  final bool showTranslation;

  const QuranReaderSettings({
    required this.arabicFontSize,
    this.translationFontSize = QuranReaderConfig.defaultTranslationFontSize,
    required this.showTranslation,
  });

  factory QuranReaderSettings.initial() {
    return const QuranReaderSettings(
      arabicFontSize: QuranReaderConfig.defaultArabicFontSize,
      translationFontSize: QuranReaderConfig.defaultTranslationFontSize,
      showTranslation: QuranReaderConfig.defaultShowTranslation,
    );
  }

  QuranReaderSettings copyWith({
    double? arabicFontSize,
    double? translationFontSize,
    bool? showTranslation,
  }) {
    return QuranReaderSettings(
      arabicFontSize: arabicFontSize ?? this.arabicFontSize,
      translationFontSize: translationFontSize ?? this.translationFontSize,
      showTranslation: showTranslation ?? this.showTranslation,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'arabicFontSize': arabicFontSize,
      'translationFontSize': translationFontSize,
      'showTranslation': showTranslation,
    };
  }

  static double _parseBoundedDouble(
    Object? rawValue, {
    required double fallback,
    required double min,
    required double max,
  }) {
    var value = fallback;
    if (rawValue is num) {
      final candidate = rawValue.toDouble();
      if (!candidate.isNaN && !candidate.isInfinite) {
        value = candidate;
      }
    }
    if (value < min) {
      return min;
    }
    if (value > max) {
      return max;
    }
    return value;
  }

  factory QuranReaderSettings.fromJson(Map<String, dynamic> json) {
    final arabicSize = _parseBoundedDouble(
      json['arabicFontSize'],
      fallback: QuranReaderConfig.defaultArabicFontSize,
      min: QuranReaderConfig.minArabicFontSize,
      max: QuranReaderConfig.maxArabicFontSize,
    );
    final translationSize = _parseBoundedDouble(
      json['translationFontSize'],
      fallback: QuranReaderConfig.defaultTranslationFontSize,
      min: QuranReaderConfig.minTranslationFontSize,
      max: QuranReaderConfig.maxTranslationFontSize,
    );

    return QuranReaderSettings(
      arabicFontSize: arabicSize,
      translationFontSize: translationSize,
      showTranslation: json['showTranslation'] as bool? ??
          QuranReaderConfig.defaultShowTranslation,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuranReaderSettings &&
          runtimeType == other.runtimeType &&
          arabicFontSize == other.arabicFontSize &&
          translationFontSize == other.translationFontSize &&
          showTranslation == other.showTranslation;

  @override
  int get hashCode => Object.hash(
        arabicFontSize,
        translationFontSize,
        showTranslation,
      );
}
