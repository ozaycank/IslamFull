import 'dart:convert';
import 'dart:math' as math;

import '../../features/tools/application/salavat_provider.dart';
import '../storage/secure_storage_service.dart';

enum LocalBackupExportStatus {
  success,
  consentRequired,
  empty,
  storageError,
}

class LocalBackupExportResult {
  final LocalBackupExportStatus status;
  final String? jsonPayload;
  final int categoryCount;

  const LocalBackupExportResult({
    required this.status,
    this.jsonPayload,
    this.categoryCount = 0,
  });
}

enum LocalBackupImportStatus {
  success,
  consentRequired,
  invalidFormat,
  storageError,
}

class LocalBackupImportResult {
  final LocalBackupImportStatus status;
  final int restoredCategoryCount;

  const LocalBackupImportResult({
    required this.status,
    this.restoredCategoryCount = 0,
  });
}

/// Pure offline JSON backup & restore service for optional locally-stored
/// religious progress data. Never transmits data over any network and always
/// enforces active [SecureStorageService.getReligiousProgressConsent].
class LocalBackupService {
  LocalBackupService._();

  static const String appIdentifier = 'IslamFull';
  static const int currentBackupSchemaVersion = 1;
  static const int maxImportBytes = 2 * 1024 * 1024;

  static Future<LocalBackupExportResult> exportLocalProgress({
    required SecureStorageService storage,
    DateTime? exportedAt,
  }) async {
    try {
      if (!await storage.getReligiousProgressConsent()) {
        return const LocalBackupExportResult(
          status: LocalBackupExportStatus.consentRequired,
        );
      }

      final data = <String, dynamic>{};

      final rawActivity = await storage.readReligiousProgressData(
        key: SecureStorageService.keyActivityRecords,
      );
      if (rawActivity != null && rawActivity.trim().isNotEmpty) {
        final decoded = jsonDecode(rawActivity);
        if (decoded is Map<String, dynamic> && decoded.isNotEmpty) {
          data['activityRecords'] = decoded;
        }
      }

      final rawLastRead = await storage.readReligiousProgressData(
        key: SecureStorageService.keyQuranLastRead,
      );
      if (rawLastRead != null && rawLastRead.trim().isNotEmpty) {
        final decoded = jsonDecode(rawLastRead);
        if (decoded is Map<String, dynamic> && decoded.isNotEmpty) {
          data['quranLastRead'] = decoded;
        }
      }

      final rawBookmarks = await storage.readReligiousProgressData(
        key: SecureStorageService.keyQuranBookmarks,
      );
      if (rawBookmarks != null && rawBookmarks.trim().isNotEmpty) {
        final decoded = jsonDecode(rawBookmarks);
        if (decoded is List<dynamic> && decoded.isNotEmpty) {
          data['quranBookmarks'] = decoded;
        }
      }

      final rawJourneySteps = await storage.readReligiousProgressData(
        key: SecureStorageService.keyJourneyReviewedSteps,
      );
      if (rawJourneySteps != null && rawJourneySteps.trim().isNotEmpty) {
        final decoded = jsonDecode(rawJourneySteps);
        if (decoded is List<dynamic> && decoded.isNotEmpty) {
          data['journeyReviewedSteps'] = decoded;
        }
      }

      final rawJourneyLast = await storage.readReligiousProgressData(
        key: SecureStorageService.keyJourneyLastVisitedStep,
      );
      if (rawJourneyLast != null && rawJourneyLast.trim().isNotEmpty) {
        data['journeyLastVisitedStep'] = rawJourneyLast.trim();
      }

      final rawElifba = await storage.readReligiousProgressData(
        key: SecureStorageService.keyElifbaProgress,
      );
      if (rawElifba != null && rawElifba.trim().isNotEmpty) {
        final decoded = jsonDecode(rawElifba);
        if (decoded is Map<String, dynamic> && decoded.isNotEmpty) {
          data['elifbaProgress'] = decoded;
        }
      }

      final rawSalavat = await storage.getSalavatCounterData();
      final parsedSalavat = SalavatState.tryParseJsonString(rawSalavat);
      if (parsedSalavat != null && parsedSalavat.hasNonDefaultData) {
        data['salavatCounter'] = parsedSalavat.toJson();
      }

      if (!await storage.getReligiousProgressConsent()) {
        return const LocalBackupExportResult(
          status: LocalBackupExportStatus.consentRequired,
        );
      }

      if (data.isEmpty) {
        return const LocalBackupExportResult(
          status: LocalBackupExportStatus.empty,
        );
      }

      final envelope = <String, dynamic>{
        'app': appIdentifier,
        'backupSchemaVersion': currentBackupSchemaVersion,
        'exportedAt': (exportedAt ?? DateTime.now().toUtc()).toIso8601String(),
        'consentVersion':
            SecureStorageService.currentReligiousProgressConsentVersion,
        'data': data,
      };

      final prettyJson = const JsonEncoder.withIndent('  ').convert(envelope);
      return LocalBackupExportResult(
        status: LocalBackupExportStatus.success,
        jsonPayload: prettyJson,
        categoryCount: data.length,
      );
    } catch (_) {
      return const LocalBackupExportResult(
        status: LocalBackupExportStatus.storageError,
      );
    }
  }

  static Future<LocalBackupImportResult> importLocalProgress({
    required SecureStorageService storage,
    required String rawJson,
  }) async {
    try {
      if (!await storage.getReligiousProgressConsent()) {
        return const LocalBackupImportResult(
          status: LocalBackupImportStatus.consentRequired,
        );
      }

      final trimmed = rawJson.trim();
      if (trimmed.isEmpty || utf8.encode(trimmed).length > maxImportBytes) {
        return const LocalBackupImportResult(
          status: LocalBackupImportStatus.invalidFormat,
        );
      }

      final dynamic decoded;
      try {
        decoded = jsonDecode(trimmed);
      } catch (_) {
        return const LocalBackupImportResult(
          status: LocalBackupImportStatus.invalidFormat,
        );
      }

      if (decoded is! Map<String, dynamic>) {
        return const LocalBackupImportResult(
          status: LocalBackupImportStatus.invalidFormat,
        );
      }

      if (decoded['app'] != appIdentifier ||
          decoded['backupSchemaVersion'] != currentBackupSchemaVersion) {
        return const LocalBackupImportResult(
          status: LocalBackupImportStatus.invalidFormat,
        );
      }

      final data = decoded['data'];
      if (data is! Map<String, dynamic> || data.isEmpty) {
        return const LocalBackupImportResult(
          status: LocalBackupImportStatus.invalidFormat,
        );
      }

      // Pre-validate every category before writing so corrupt payloads never
      // partially overwrite existing local data.
      final writes = <({String key, String value})>[];

      if (data.containsKey('activityRecords')) {
        final records = data['activityRecords'];
        if (records is! Map<String, dynamic>) {
          return const LocalBackupImportResult(
            status: LocalBackupImportStatus.invalidFormat,
          );
        }
        writes.add(
          (
            key: SecureStorageService.keyActivityRecords,
            value: jsonEncode(records),
          ),
        );
      }

      if (data.containsKey('quranLastRead')) {
        final lastRead = data['quranLastRead'];
        if (lastRead is! Map<String, dynamic> || !_isValidVerseMap(lastRead)) {
          return const LocalBackupImportResult(
            status: LocalBackupImportStatus.invalidFormat,
          );
        }
        writes.add(
          (
            key: SecureStorageService.keyQuranLastRead,
            value: jsonEncode(lastRead),
          ),
        );
      }

      if (data.containsKey('quranBookmarks')) {
        final bookmarks = data['quranBookmarks'];
        if (bookmarks is! List<dynamic> ||
            !bookmarks.every(
              (item) => item is Map<String, dynamic> && _isValidVerseMap(item),
            )) {
          return const LocalBackupImportResult(
            status: LocalBackupImportStatus.invalidFormat,
          );
        }
        writes.add(
          (
            key: SecureStorageService.keyQuranBookmarks,
            value: jsonEncode(bookmarks),
          ),
        );
      }

      if (data.containsKey('journeyReviewedSteps')) {
        final steps = data['journeyReviewedSteps'];
        if (steps is! List<dynamic> ||
            !steps.every((item) => item is String && item.trim().isNotEmpty)) {
          return const LocalBackupImportResult(
            status: LocalBackupImportStatus.invalidFormat,
          );
        }
        writes.add(
          (
            key: SecureStorageService.keyJourneyReviewedSteps,
            value: jsonEncode(steps),
          ),
        );
      }

      if (data.containsKey('journeyLastVisitedStep')) {
        final lastStep = data['journeyLastVisitedStep'];
        if (lastStep is! String || lastStep.trim().isEmpty) {
          return const LocalBackupImportResult(
            status: LocalBackupImportStatus.invalidFormat,
          );
        }
        writes.add(
          (
            key: SecureStorageService.keyJourneyLastVisitedStep,
            value: lastStep.trim(),
          ),
        );
      }

      if (data.containsKey('elifbaProgress')) {
        final elifba = data['elifbaProgress'];
        if (elifba is! Map<String, dynamic>) {
          return const LocalBackupImportResult(
            status: LocalBackupImportStatus.invalidFormat,
          );
        }
        writes.add(
          (
            key: SecureStorageService.keyElifbaProgress,
            value: jsonEncode(elifba),
          ),
        );
      }

      SalavatState? salavatToRestore;
      if (data.containsKey('salavatCounter')) {
        final salavatRaw = data['salavatCounter'];
        if (salavatRaw is! Map<String, dynamic>) {
          return const LocalBackupImportResult(
            status: LocalBackupImportStatus.invalidFormat,
          );
        }
        final parsedSalavat = SalavatState.tryParseMap(salavatRaw);
        if (parsedSalavat == null) {
          return const LocalBackupImportResult(
            status: LocalBackupImportStatus.invalidFormat,
          );
        }
        salavatToRestore = parsedSalavat;
      }

      final totalCategories =
          writes.length + (salavatToRestore != null ? 1 : 0);
      if (totalCategories == 0) {
        return const LocalBackupImportResult(
          status: LocalBackupImportStatus.invalidFormat,
        );
      }

      for (final entry in writes) {
        await storage.writeReligiousProgressData(
          key: entry.key,
          value: entry.value,
        );
      }

      if (salavatToRestore != null) {
        final existingSalavat = SalavatState.tryParseJsonString(
          await storage.getSalavatCounterData(),
        );
        final safeLifetime = math.max(
          existingSalavat?.lifetimeTotal ?? 0,
          salavatToRestore.lifetimeTotal,
        );
        final mergedSalavat = salavatToRestore.copyWith(
          lifetimeTotal: safeLifetime,
        );
        await storage.setSalavatCounterData(
          jsonEncode(mergedSalavat.toJson()),
        );
      }

      return LocalBackupImportResult(
        status: LocalBackupImportStatus.success,
        restoredCategoryCount: totalCategories,
      );
    } catch (_) {
      return const LocalBackupImportResult(
        status: LocalBackupImportStatus.storageError,
      );
    }
  }

  static bool _isValidVerseMap(Map<String, dynamic> map) {
    final surah = map['surahNumber'];
    final ayah = map['ayahNumber'];
    return surah is int &&
        surah >= 1 &&
        surah <= 114 &&
        ayah is int &&
        ayah >= 1;
  }
}
