import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, dynamic> loadArb(String locale) => jsonDecode(
        File('lib/l10n/arb/app_$locale.arb').readAsStringSync(),
      ) as Map<String, dynamic>;

  test('Tanzil attribution and license terms are visible in the app', () {
    final sourceScreen = File(
      'lib/features/quran/presentation/screens/quran_sources_screen.dart',
    ).readAsStringSync();
    final sourceMetadata = File('assets/data/quran/SOURCE.md')
        .readAsStringSync();
    final enArb = loadArb('en');
    final trArb = loadArb('tr');
    final arArb = loadArb('ar');

    expect(sourceScreen, contains('https://tanzil.net'));
    expect(sourceScreen, contains('https://tanzil.net/docs/Text_License'));
    expect(sourceScreen, contains('l10n.quranSourcesArabicDescription'));
    expect(sourceScreen, contains('l10n.quranSourcesArabicLicense'));
    expect(enArb['quranSourcesArabicDescription'], contains('Tanzil Project'));
    expect(enArb['quranSourcesArabicLicense'], contains('CC BY 3.0'));
    expect(trArb['quranSourcesArabicDescription'], contains('Tanzil Projesi'));
    expect(trArb['quranSourcesArabicLicense'], contains('CC BY 3.0'));
    expect(arArb['quranSourcesArabicDescription'], contains('مشروع تنزيل'));
    expect(arArb['quranSourcesArabicLicense'], contains('CC BY 3.0'));
    expect(sourceMetadata, contains('https://tanzil.net/docs/Text_License'));
  });

  test('Turkish translation provenance, version and QuranEnc policy are documented and visible in the app', () {
    final metadata = File('assets/data/quran/translations/tr/SOURCE.md')
        .readAsStringSync();
    final sourceScreen = File(
      'lib/features/quran/presentation/screens/quran_sources_screen.dart',
    ).readAsStringSync();
    final enArb = loadArb('en');
    final trArb = loadArb('tr');
    final arArb = loadArb('ar');

    expect(metadata, contains('turkish_rwwad'));
    expect(metadata, contains('V1.0.4'));
    expect(metadata, contains('Rowad Tercüme Merkezi'));
    expect(metadata, contains('Rowwad Translation Center'));
    expect(metadata, contains('https://quranenc.com/tr/browse/turkish_rwwad'));
    expect(
      metadata,
      contains(
        'https://github.com/IslamHouse-API/multilingual-quran-hadith-islamic-content-database-api-hub',
      ),
    );
    expect(metadata, contains('info@quranenc.com'));
    expect(metadata, isNot(contains('Not independently verified.')));
    expect(metadata, isNot(contains('Erhan Aktaş')));
    expect(metadata, isNot(contains('CC BY-NC-SA 4.0')));

    expect(
      sourceScreen,
      contains('https://quranenc.com/tr/browse/turkish_rwwad'),
    );
    expect(
      sourceScreen,
      contains(
        'https://github.com/IslamHouse-API/multilingual-quran-hadith-islamic-content-database-api-hub',
      ),
    );
    expect(trArb['quranSourcesTurkishDescription'], contains('Rowad Tercüme Merkezi'));
    expect(trArb['quranSourcesTurkishDescription'], contains('V1.0.4'));
    expect(trArb['quranSourcesTurkishLicense'], contains('info@quranenc.com'));
    expect(enArb['quranSourcesTurkishDescription'], contains('Rowwad Translation Center'));
    expect(enArb['quranSourcesTurkishDescription'], contains('V1.0.4'));
    expect(enArb['quranSourcesTurkishLicense'], contains('info@quranenc.com'));
    expect(arArb['quranSourcesTurkishDescription'], contains('مركز رواد للترجمة'));
    expect(arArb['quranSourcesTurkishDescription'], contains('V1.0.4'));
    expect(arArb['quranSourcesTurkishLicense'], contains('info@quranenc.com'));

    for (final arb in [enArb, trArb, arArb]) {
      expect(arb.containsKey('turkishTranslationDescription'), isFalse);
      expect(arb.containsKey('turkishTranslationLicense'), isFalse);
      expect(arb.containsKey('turkishComparisonLinkLabel'), isFalse);
      expect(arb.containsKey('turkishTermsLinkLabel'), isFalse);
    }
  });

  test('English translation provenance, version and QuranEnc policy are documented and visible in the app', () {
    final metadata = File('assets/data/quran/translations/en/SOURCE.md')
        .readAsStringSync();
    final sourceScreen = File(
      'lib/features/quran/presentation/screens/quran_sources_screen.dart',
    ).readAsStringSync();
    final enArb = loadArb('en');
    final trArb = loadArb('tr');
    final arArb = loadArb('ar');

    expect(metadata, contains('english_rwwad'));
    expect(metadata, contains('V1.0.22'));
    expect(metadata, contains('Rowwad Translation Center'));
    expect(metadata, contains('https://quranenc.com/en/browse/english_rwwad'));
    expect(
      metadata,
      contains(
        'https://github.com/IslamHouse-API/multilingual-quran-hadith-islamic-content-database-api-hub',
      ),
    );
    expect(metadata, contains('info@quranenc.com'));
    expect(metadata, isNot(contains('druvx13/Quran-data')));

    expect(
      sourceScreen,
      contains('https://quranenc.com/en/browse/english_rwwad'),
    );
    expect(sourceScreen, isNot(contains('wikisource.org')));
    expect(trArb['quranSourcesEnglishDescription'], contains('Rowad Tercüme Merkezi'));
    expect(trArb['quranSourcesEnglishDescription'], contains('V1.0.22'));
    expect(trArb['quranSourcesEnglishLicense'], contains('info@quranenc.com'));
    expect(enArb['quranSourcesEnglishDescription'], contains('Rowwad Translation Center'));
    expect(enArb['quranSourcesEnglishDescription'], contains('V1.0.22'));
    expect(enArb['quranSourcesEnglishLicense'], contains('info@quranenc.com'));
    expect(arArb['quranSourcesEnglishDescription'], contains('مركز رواد للترجمة'));
    expect(arArb['quranSourcesEnglishDescription'], contains('V1.0.22'));
    expect(arArb['quranSourcesEnglishLicense'], contains('info@quranenc.com'));
  });

  test('Quran sources screen is reachable from the Quran home screen', () {
    final routes = File('lib/core/routing/app_routes.dart').readAsStringSync();
    final router = File('lib/core/routing/app_router.dart').readAsStringSync();
    final home = File(
      'lib/features/quran/presentation/screens/quran_home_screen.dart',
    ).readAsStringSync();

    expect(routes, contains("quranSourcesSegment = 'sources'"));
    expect(router, contains('QuranSourcesScreen()'));
    expect(home, contains(r"'${AppRoutes.quran}/sources'"));
    expect(home, contains('l10n.quranSourcesTooltip'));
  });

  test('ARB files include localized Turkish, English and Arabic source copy', () {
    final enArb = loadArb('en');
    final trArb = loadArb('tr');
    final arArb = loadArb('ar');

    expect(trArb['quranSourcesTitle'], 'Kur’an kaynakları ve atıflar');
    expect(enArb['quranSourcesTitle'], 'Quran sources and attributions');
    expect(arArb['quranSourcesTitle'], 'مصادر القرآن والإسناد');
  });
}
