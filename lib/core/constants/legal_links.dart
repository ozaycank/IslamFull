class LegalLinks {
  LegalLinks._();

  static const String privacyPolicyUrl =
      'https://ozaycank.github.io/IslamFull/privacy.html';

  static const String privacyPolicyUrlTr =
      'https://ozaycank.github.io/IslamFull/privacy-tr.html';

  static const String privacyPolicyUrlAr =
      'https://ozaycank.github.io/IslamFull/privacy-ar.html';

  static const String privacyContactEmail = 'islamfull.app@gmail.com';

  static Uri get privacyPolicyUri => Uri.parse(privacyPolicyUrl);

  static Uri privacyPolicyUriForLanguage(String languageCode) {
    final normalized = languageCode.toLowerCase();
    if (normalized.startsWith('tr')) {
      return Uri.parse(privacyPolicyUrlTr);
    }
    if (normalized.startsWith('ar')) {
      return Uri.parse(privacyPolicyUrlAr);
    }
    return Uri.parse(privacyPolicyUrl);
  }

  static Uri get privacyContactUri => Uri(
        scheme: 'mailto',
        path: privacyContactEmail,
      );
}
