import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Tanzil attribution and license terms are visible in the app', () {
    final sourceScreen = File(
      'lib/features/quran/presentation/screens/quran_sources_screen.dart',
    ).readAsStringSync();
    final sourceMetadata = File('assets/data/quran/SOURCE.md')
        .readAsStringSync();

    expect(sourceScreen, contains('Tanzil Project'));
    expect(sourceScreen, contains('https://tanzil.net'));
    expect(sourceScreen, contains('https://tanzil.net/docs/Text_License'));
    expect(sourceScreen, contains('CC BY 3.0'));
    expect(sourceMetadata, contains('https://tanzil.net/docs/Text_License'));
  });

  test('Turkish translation provenance, version and QuranEnc policy are documented and visible in the app', () {
    final metadata = File('assets/data/quran/translations/tr/SOURCE.md')
        .readAsStringSync();

    final sourceScreen = File(
      'lib/features/quran/presentation/screens/quran_sources_screen.dart',
    ).readAsStringSync();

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

    expect(sourceScreen, contains('Rowad Tercüme Merkezi'));
    expect(sourceScreen, contains('Rowwad Translation Center'));
    expect(sourceScreen, contains('مركز رواد للترجمة'));
    expect(sourceScreen, contains('QuranEnc.com'));
    expect(sourceScreen, contains('V1.0.4'));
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
    expect(sourceScreen, contains('info@quranenc.com'));

    expect(sourceScreen, isNot(contains('not been independently verified')));
    expect(
      sourceScreen,
      isNot(
        contains(
          'https://quran.com/tr/bakara/26/translations/quran.tr.diyanet',
        ),
      ),
    );
    expect(sourceScreen, isNot(contains('Erhan Aktaş')));
    expect(sourceScreen, isNot(contains('CC BY-NC-SA 4.0')));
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
  });

  test('source screen includes Turkish, English and Arabic copy', () {
    final sourceScreen = File(
      'lib/features/quran/presentation/screens/quran_sources_screen.dart',
    ).readAsStringSync();

    expect(sourceScreen, contains('Kur’an kaynakları ve atıflar'));
    expect(sourceScreen, contains('Quran sources and attributions'));
    expect(sourceScreen, contains('مصادر القرآن والإسناد'));
  });
}
