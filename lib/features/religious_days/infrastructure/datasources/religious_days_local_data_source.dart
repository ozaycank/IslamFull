import 'dart:convert';

import 'package:flutter/services.dart';

import '../../domain/entities/religious_day_event.dart';
import '../models/religious_day_event_model.dart';

abstract class ReligiousDaysLocalDataSource {
  Future<ReligiousDaysCalendar> loadCalendar();
}

/// Loads the bundled offline religious days JSON asset once and caches the
/// parsed result in memory for subsequent consumers.
class ReligiousDaysLocalDataSourceImpl implements ReligiousDaysLocalDataSource {
  ReligiousDaysLocalDataSourceImpl({
    AssetBundle? bundle,
    this.assetPath = defaultAssetPath,
  }) : _bundle = bundle ?? rootBundle;

  static const String defaultAssetPath =
      'assets/data/religious_days/religious_days.json';

  final AssetBundle _bundle;
  final String assetPath;

  Future<ReligiousDaysCalendar>? _inFlightOrCached;

  @override
  Future<ReligiousDaysCalendar> loadCalendar() {
    final existing = _inFlightOrCached;
    if (existing != null) {
      return existing;
    }

    final future = _readAndParse();
    _inFlightOrCached = future;

    return future.catchError((Object error, StackTrace stackTrace) {
      if (identical(_inFlightOrCached, future)) {
        _inFlightOrCached = null;
      }
      Error.throwWithStackTrace(error, stackTrace);
    });
  }

  Future<ReligiousDaysCalendar> _readAndParse() async {
    final rawJson = await _bundle.loadString(assetPath);
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException(
        'Religious days JSON root must be an object.',
      );
    }
    return ReligiousDaysCalendarParser.parseCalendar(decoded);
  }
}
