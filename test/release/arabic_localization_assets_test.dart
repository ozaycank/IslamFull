import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islamfull/features/prayer/shared/presentation/utils/presentation_localizer.dart';
import 'package:islamfull/features/religious_days/presentation/utils/religious_days_localizer.dart';
import 'package:islamfull/l10n/generated/app_localizations.dart';

Set<String> _extractIcuPlaceholders(String value) {
  final matches = RegExp(
    r'\{([A-Za-z][A-Za-z0-9_]*)(?:\s*,\s*(?:plural|select|selectordinal)\s*,|\})',
  ).allMatches(value);
  return matches.map((m) => m.group(1)!).toSet();
}

void main() {
  test(
    'TR, EN, and AR ARBs have identical keys, order, and ICU placeholders',
    () {
      final en = jsonDecode(
        File('lib/l10n/arb/app_en.arb').readAsStringSync(),
      ) as Map<String, dynamic>;

      final tr = jsonDecode(
        File('lib/l10n/arb/app_tr.arb').readAsStringSync(),
      ) as Map<String, dynamic>;

      final ar = jsonDecode(
        File('lib/l10n/arb/app_ar.arb').readAsStringSync(),
      ) as Map<String, dynamic>;

      List<String> orderedKeys(Map<String, dynamic> values) => values.keys
          .where(
            (key) => !key.startsWith('@'),
          )
          .toList();

      final enKeys = orderedKeys(en);
      final trKeys = orderedKeys(tr);
      final arKeys = orderedKeys(ar);

      expect(enKeys, isNotEmpty);
      expect(trKeys, enKeys);
      expect(arKeys, enKeys);
      expect(en['@@locale'], 'en');
      expect(tr['@@locale'], 'tr');
      expect(ar['@@locale'], 'ar');

      for (final key in enKeys) {
        final enText = en[key] as String;
        final trText = tr[key] as String;
        final arText = ar[key] as String;

        expect(enText.trim(), isNotEmpty, reason: 'Empty EN value in $key');
        expect(trText.trim(), isNotEmpty, reason: 'Empty TR value in $key');
        expect(arText.trim(), isNotEmpty, reason: 'Empty AR value in $key');

        expect(
          _extractIcuPlaceholders(arText),
          _extractIcuPlaceholders(enText),
          reason: 'Arabic placeholder mismatch in $key',
        );

        expect(
          _extractIcuPlaceholders(trText),
          _extractIcuPlaceholders(enText),
          reason: 'Turkish placeholder mismatch in $key',
        );
      }

      // Guard against the historical copy-paste bug where step 7 repeated step 6.
      expect(en['prayerGuideStep7Desc'], isNot(en['prayerGuideStep6Desc']));
      expect(tr['prayerGuideStep7Desc'], isNot(tr['prayerGuideStep6Desc']));
      expect(ar['prayerGuideStep7Desc'], isNot(ar['prayerGuideStep6Desc']));
    },
  );

  test(
    'Every ARB localization key is referenced in lib/ source code',
    () {
      final en = jsonDecode(
        File('lib/l10n/arb/app_en.arb').readAsStringSync(),
      ) as Map<String, dynamic>;

      final keys = en.keys.where((k) => !k.startsWith('@')).toList();

      final sourceBuffer = StringBuffer();
      for (final entity in Directory('lib').listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) {
          continue;
        }
        final normalizedPath = entity.path.replaceAll('\\', '/');
        if (normalizedPath.contains('/l10n/generated/')) {
          continue;
        }
        sourceBuffer.writeln(entity.readAsStringSync());
      }
      final allSource = sourceBuffer.toString();

      final unused = <String>[
        for (final key in keys)
          if (!RegExp('\\.$key\\b').hasMatch(allSource)) key,
      ];

      expect(
        unused,
        isEmpty,
        reason: 'Unused localization keys found: $unused',
      );
    },
  );

  test(
    'Arabic UI strings have no accidental EN/TR fallback text',
    () {
      final ar = jsonDecode(
        File('lib/l10n/arb/app_ar.arb').readAsStringSync(),
      ) as Map<String, dynamic>;

      const allowedNonArabicKeys = <String>{
        'appTitle',
        'languageEnglish',
        'languageTurkish',
        'tasbihSegmentProgress',
        'duaWakeTransliteration',
        'duaSleepTransliteration',
        'duaLeavingHomeTransliteration',
        'duaRestroomTransliteration',
        'duaAfterMealTransliteration',
        'duaTravelTransliteration',
        'duaAfterPrayerDhikrTransliteration',
        'duaRabbanaGoodnessTransliteration',
        'duaRabbanaSteadfastTransliteration',
        'duaRabbanaPrayerTransliteration',
        'duaRabbanaKnowledgeTransliteration',
        'duaRabbanaFamilyTransliteration',
        'homeShahadaTransliteration',
      };

      final arabicScript = RegExp(r'[\u0600-\u06FF]');

      for (final entry in ar.entries) {
        if (entry.key.startsWith('@') ||
            allowedNonArabicKeys.contains(entry.key)) {
          continue;
        }

        expect(
          arabicScript.hasMatch(entry.value as String),
          isTrue,
          reason: 'Arabic text not found in ${entry.key}',
        );
      }
    },
  );

  test(
    'English and Arabic ICU plurals produce grammatically accurate forms',
    () async {
      final en = await AppLocalizations.delegate.load(const Locale('en'));
      final ar = await AppLocalizations.delegate.load(const Locale('ar'));
      final tr = await AppLocalizations.delegate.load(const Locale('tr'));

      expect(en.quranAyahCount(1), '1 Ayah');
      expect(en.quranAyahCount(7), '7 Ayahs');
      expect(ar.quranAyahCount(1), 'آية واحدة');
      expect(ar.quranAyahCount(2), 'آيتان');
      expect(ar.quranAyahCount(7), '7 آيات');
      expect(ar.quranAyahCount(286), '286 آية');

      expect(en.homeSavedAyahs(1), '1 saved ayah');
      expect(en.homeSavedAyahs(3), '3 saved ayahs');
      expect(ar.homeSavedAyahs(0), 'لا توجد آيات محفوظة');
      expect(ar.homeSavedAyahs(1), 'آية واحدة محفوظة');
      expect(ar.homeSavedAyahs(2), 'آيتان محفوظتان');
      expect(ar.homeSavedAyahs(5), '5 آيات محفوظة');
      expect(ar.homeSavedAyahs(12), '12 آية محفوظة');

      expect(en.statsDays(1), '1 Day');
      expect(en.statsDays(5), '5 Days');
      expect(ar.statsDays(1), 'يوم واحد');
      expect(ar.statsDays(2), 'يومان');
      expect(ar.statsDays(5), '5 أيام');

      expect(en.notificationMinutesBefore(1), '1 minute before');
      expect(en.notificationMinutesBefore(10), '10 minutes before');
      expect(ar.notificationMinutesBefore(1), 'قبل دقيقة واحدة');
      expect(ar.notificationMinutesBefore(2), 'قبل دقيقتين');
      expect(ar.notificationMinutesBefore(5), 'قبل 5 دقائق');
      expect(ar.notificationMinutesBefore(15), 'قبل 15 دقيقة');

      expect(
        en.prayerNotificationApproaching('Asr', 1),
        '1 minute until Asr prayer.',
      );
      expect(
        ar.prayerNotificationApproaching('العصر', 5),
        'تبقّت 5 دقائق على صلاة العصر.',
      );
      expect(
        ar.prayerNotificationApproaching('العصر', 15),
        'تبقّت 15 دقيقة على صلاة العصر.',
      );

      expect(en.religiousDaysCountdownInDays(1), '1 day left');
      expect(en.religiousDaysCountdownInDays(4), '4 days left');
      expect(ar.religiousDaysCountdownInDays(1), 'بقي يوم واحد');
      expect(ar.religiousDaysCountdownInDays(2), 'بقي يومان');
      expect(ar.religiousDaysCountdownInDays(5), 'بقي 5 أيام');
      expect(ar.religiousDaysCountdownInDays(17), 'بقي 17 يومًا');

      expect(en.homeRemaining('01:20:00'), '01:20:00 remaining');
      expect(tr.homeRemaining('01:20:00'), '01:20:00 kaldı');
      expect(ar.homeRemaining('01:20:00'), 'تبقّى 01:20:00');

      expect(en.quranSearchResultsCount(1), '1 matching verse');
      expect(en.quranSearchResultsCount(12), '12 matching verses');
      expect(tr.quranSearchResultsCount(4), '4 eşleşen ayet');
      expect(ar.quranSearchResultsCount(0), 'لا توجد آيات مطابقة');
      expect(ar.quranSearchResultsCount(1), 'آية واحدة مطابقة');
      expect(ar.quranSearchResultsCount(2), 'آيتان مطابقتان');
      expect(ar.quranSearchResultsCount(5), '5 آيات مطابقة');
      expect(ar.quranSearchResultsCount(15), '15 آية مطابقة');

      expect(en.tasbihRoundsCompleted(0), '0 rounds');
      expect(en.tasbihRoundsCompleted(1), '1 round completed');
      expect(en.tasbihRoundsCompleted(3), '3 rounds completed');
      expect(tr.tasbihRoundsCompleted(2), '2 tur tamamlandı');
      expect(ar.tasbihRoundsCompleted(0), '0 دورات');
      expect(ar.tasbihRoundsCompleted(1), 'دورة واحدة مكتملة');
      expect(ar.tasbihRoundsCompleted(2), 'دورتان مكتملتان');
      expect(ar.tasbihRoundsCompleted(4), '4 دورات مكتملة');
      expect(ar.tasbihRoundsCompleted(12), '12 دورة مكتملة');

      expect(
        en.privacyBackupImportSuccess(1),
        '1 data category restored successfully.',
      );
      expect(
        en.privacyBackupImportSuccess(4),
        '4 data categories restored successfully.',
      );
      expect(
        tr.privacyBackupImportSuccess(3),
        '3 veri kategorisi başarıyla geri yüklendi.',
      );
      expect(
        ar.privacyBackupImportSuccess(1),
        'تمت استعادة فئة بيانات واحدة بنجاح.',
      );
      expect(
        ar.privacyBackupImportSuccess(2),
        'تمت استعادة فئتي بيانات بنجاح.',
      );
      expect(
        ar.privacyBackupImportSuccess(4),
        'تمت استعادة 4 فئات بيانات بنجاح.',
      );
    },
  );

  testWidgets(
    'Shawwal Hijri dates localize as Shawwal rather than Shaaban',
    (tester) async {
      late String smartHijri;
      late String? religiousDayHijri;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('tr'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Builder(
            builder: (context) {
              smartHijri = PresentationLocalizer.formatSmartHijri(
                context,
                '1 Shawwal 1448',
              );
              religiousDayHijri = ReligiousDaysLocalizer.formatHijriDate(
                context,
                '1 Shawwal 1448',
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(smartHijri, '1 Şevval 1448');
      expect(religiousDayHijri, '1 Şevval 1448');
    },
  );
}
