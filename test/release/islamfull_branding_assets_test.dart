import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('IslamFull branded assets are included in source tree', () {
    const paths = [
      'assets/branding/islamfull_app_icon.svg',
      'assets/branding/islamfull_mark.svg',
      'web/favicon.png',
      'web/icons/Icon-192.png',
      'web/icons/Icon-512.png',
      'web/icons/Icon-maskable-192.png',
      'web/icons/Icon-maskable-512.png',
    ];
    for (final path in paths) {
      expect(File(path).existsSync(), isTrue, reason: 'Missing asset: $path');
    }
  });

  test('Web theme and package branding are consistent', () {
    final manifest = File('web/manifest.json').readAsStringSync();
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(manifest, contains('"name": "IslamFull"'));
    expect(manifest, contains('"theme_color": "#1B5E20"'));
    expect(manifest, contains('"background_color": "#FFFDF7"'));
    expect(pubspec, contains('assets/branding/islamfull_app_icon.svg'));
  });

  test('Phase 8 minimal editorial illustrations exist and stay lightweight', () {
    final kaabaFile = File('assets/illustrations/kaaba.png');
    expect(kaabaFile.existsSync(), isTrue);
    final kaabaBytes = kaabaFile.readAsBytesSync();
    expect(kaabaBytes.length, lessThan(120 * 1024));
    final kaabaHeader = ByteData.sublistView(kaabaBytes);
    expect(kaabaHeader.getUint32(0), 0x89504E47);
    expect(kaabaHeader.getUint32(16), 512);
    expect(kaabaHeader.getUint32(20), 512);

    const jpegBanners = [
      'assets/illustrations/prayer_arch_motif.jpg',
      'assets/illustrations/info_center_hero.jpg',
      'assets/illustrations/religious_days_banner.jpg',
    ];
    for (final path in jpegBanners) {
      final file = File(path);
      expect(file.existsSync(), isTrue, reason: 'Missing illustration: $path');
      final bytes = file.readAsBytesSync();
      expect(bytes.length, greaterThan(5 * 1024), reason: path);
      expect(bytes.length, lessThan(120 * 1024), reason: path);
      expect(bytes[0], 0xFF, reason: 'Invalid JPEG SOI: $path');
      expect(bytes[1], 0xD8, reason: 'Invalid JPEG SOI: $path');
    }
  });

  test('User-facing platform configs and ARBs contain no legacy brand names', () {
    const filesToAudit = [
      'lib/l10n/arb/app_en.arb',
      'lib/l10n/arb/app_tr.arb',
      'lib/l10n/arb/app_ar.arb',
      'android/app/src/main/AndroidManifest.xml',
      'ios/Runner/Info.plist',
      'ios/Runner/en.lproj/InfoPlist.strings',
      'ios/Runner/tr.lproj/InfoPlist.strings',
      'ios/Runner/ar.lproj/InfoPlist.strings',
      'web/index.html',
      'web/manifest.json',
    ];
    for (final path in filesToAudit) {
      final content = File(path).readAsStringSync().toLowerCase();
      expect(
        content.contains('noorlife'),
        isFalse,
        reason: 'Legacy brand name leaked into $path',
      );
      expect(
        content.contains('islamfull'),
        isTrue,
        reason: 'Expected IslamFull branding in $path',
      );
    }
  });
}
