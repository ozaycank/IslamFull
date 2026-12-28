import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:islamfull/features/religious_days/domain/entities/religious_day_event.dart';
import 'package:islamfull/features/religious_days/infrastructure/datasources/religious_days_local_data_source.dart';
import 'package:islamfull/features/religious_days/infrastructure/models/religious_day_event_model.dart';

class _CountingAssetBundle extends CachingAssetBundle {
  _CountingAssetBundle(this._delegate);

  final AssetBundle _delegate;
  int loadStringCalls = 0;

  @override
  Future<ByteData> load(String key) => _delegate.load(key);

  @override
  Future<String> loadString(String key, {bool cache = true}) {
    loadStringCalls++;
    return _delegate.loadString(key, cache: cache);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled religious_days.json contains all 28 verified Diyanet 2027-2028 events in order', () async {
    final dataSource = ReligiousDaysLocalDataSourceImpl();
    final calendar = await dataSource.loadCalendar();

    expect(calendar.schemaVersion, 1);
    expect(calendar.countryCode, 'TR');
    expect(calendar.calendarSource, 'T.C. Diyanet İşleri Başkanlığı');
    expect(calendar.coverageStart, DateTime(2027, 1, 1));
    expect(calendar.coverageEnd, DateTime(2028, 12, 31));
    expect(
      calendar.sourceUrls,
      containsAll([
        'https://vakithesaplama.diyanet.gov.tr/icerik.php?icerik=154',
        'https://vakithesaplama.diyanet.gov.tr/icerik.php?icerik=185',
      ]),
    );

    expect(calendar.events, hasLength(28));

    final events2027 = calendar.events
        .where((e) => e.startDate.year == 2027)
        .toList();
    final events2028 = calendar.events
        .where((e) => e.startDate.year == 2028)
        .toList();
    expect(events2027, hasLength(14));
    expect(events2028, hasLength(14));

    // Verify chronological order and coverage bounds.
    for (var i = 0; i < calendar.events.length; i++) {
      final event = calendar.events[i];
      expect(event.startDate.isBefore(calendar.coverageStart), isFalse);
      expect(event.endDate.isAfter(calendar.coverageEnd), isFalse);
      expect(event.endDate.isBefore(event.startDate), isFalse);
      if (i > 0) {
        expect(
          event.startDate.isBefore(calendar.events[i - 1].startDate),
          isFalse,
          reason: 'Events must remain chronologically ordered at ${event.id}',
        );
      }
    }

    final byId = {for (final e in calendar.events) e.id: e};

    // Verify representative 2027 single-date night and multi-day Eid events.
    final mirac2027First = byId['mirac_kandili_2027_1448']!;
    expect(mirac2027First.startDate, DateTime(2027, 1, 4));
    expect(mirac2027First.endDate, DateTime(2027, 1, 4));
    expect(mirac2027First.isNightEvent, isTrue);
    expect(mirac2027First.isDualNightDate, isFalse);

    final mirac2027Second = byId['mirac_kandili_2027_1449']!;
    expect(mirac2027Second.startDate, DateTime(2027, 12, 24));
    expect(mirac2027Second.endDate, DateTime(2027, 12, 24));

    final ramazanBayrami2027 = byId['ramazan_bayrami_2027_1448']!;
    expect(ramazanBayrami2027.type, ReligiousDayType.bayram);
    expect(ramazanBayrami2027.startDate, DateTime(2027, 3, 9));
    expect(ramazanBayrami2027.endDate, DateTime(2027, 3, 11));
    expect(ramazanBayrami2027.totalDays, 3);

    final kurbanBayrami2027 = byId['kurban_bayrami_2027_1448']!;
    expect(kurbanBayrami2027.type, ReligiousDayType.bayram);
    expect(kurbanBayrami2027.startDate, DateTime(2027, 5, 16));
    expect(kurbanBayrami2027.endDate, DateTime(2027, 5, 19));
    expect(kurbanBayrami2027.totalDays, 4);

    // Verify all six 2028 Diyanet dual-date night entries preserve both dates.
    final expectedDualNights2028 = <String, (DateTime, DateTime)>{
      'berat_kandili_2028_1449': (DateTime(2028, 1, 11), DateTime(2028, 1, 12)),
      'kadir_gecesi_2028_1449': (DateTime(2028, 2, 22), DateTime(2028, 2, 23)),
      'mevlid_kandili_2028_1450': (DateTime(2028, 8, 2), DateTime(2028, 8, 3)),
      'regaib_kandili_2028_1450': (
        DateTime(2028, 11, 23),
        DateTime(2028, 11, 24),
      ),
      'mirac_kandili_2028_1450': (
        DateTime(2028, 12, 13),
        DateTime(2028, 12, 14),
      ),
      'berat_kandili_2028_1450': (
        DateTime(2028, 12, 30),
        DateTime(2028, 12, 31),
      ),
    };

    for (final entry in expectedDualNights2028.entries) {
      final event = byId[entry.key]!;
      expect(event.type, ReligiousDayType.kandil);
      expect(event.isNightEvent, isTrue);
      expect(event.isDualNightDate, isTrue);
      expect(event.startDate, entry.value.$1);
      expect(event.endDate, entry.value.$2);
    }
  });

  test('ReligiousDaysLocalDataSourceImpl reads the JSON asset only once across repeated calls', () async {
    final countingBundle = _CountingAssetBundle(rootBundle);
    final dataSource = ReligiousDaysLocalDataSourceImpl(bundle: countingBundle);

    final results = await Future.wait([
      dataSource.loadCalendar(),
      dataSource.loadCalendar(),
    ]);
    final third = await dataSource.loadCalendar();

    expect(countingBundle.loadStringCalls, 1);
    expect(identical(results[0], results[1]), isTrue);
    expect(identical(results[0], third), isTrue);
  });

  test(
    'ReligiousDaysCalendarParser rejects invalid dates and duplicate event IDs',
    () {
      expect(
        () => ReligiousDaysCalendarParser.parseIsoDate(
          '2027-02-30',
          fieldName: 'startDate',
        ),
        throwsFormatException,
      );

      expect(
        () => ReligiousDaysCalendarParser.parseCalendar({
          'schemaVersion': 1,
          'countryCode': 'TR',
          'calendarSource': 'Diyanet',
          'coverageStart': '2027-01-01',
          'coverageEnd': '2027-12-31',
          'events': [
            {
              'id': 'dup_id',
              'type': 'kandil',
              'titleKey': 'miracKandili',
              'startDate': '2027-01-04',
              'endDate': '2027-01-04',
              'isNightEvent': true,
            },
            {
              'id': 'dup_id',
              'type': 'kandil',
              'titleKey': 'beratKandili',
              'startDate': '2027-01-22',
              'endDate': '2027-01-22',
              'isNightEvent': true,
            },
          ],
        }),
        throwsFormatException,
      );
    },
  );
}
