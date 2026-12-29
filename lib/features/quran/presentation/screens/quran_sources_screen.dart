import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/extensions/context_extensions.dart';

class QuranSourcesScreen extends StatelessWidget {
  const QuranSourcesScreen({super.key});

  static const String _tanzilUrl = 'https://tanzil.net';
  static const String _tanzilLicenseUrl = 'https://tanzil.net/docs/Text_License';
  static const String _turkishQuranEncUrl =
      'https://quranenc.com/tr/browse/turkish_rwwad';
  static const String _englishQuranEncUrl =
      'https://quranenc.com/en/browse/english_rwwad';
  static const String _republishingPolicyUrl =
      'https://github.com/IslamHouse-API/multilingual-quran-hadith-islamic-content-database-api-hub';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.quranSourcesTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              l10n.quranSourcesIntro,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            _SourceCard(
              title: l10n.quranSourcesArabicTitle,
              description: l10n.quranSourcesArabicDescription,
              license: l10n.quranSourcesArabicLicense,
              linkLabel: l10n.quranSourcesTanzilLinkLabel,
              url: _tanzilUrl,
              secondaryLinkLabel: l10n.quranSourcesTanzilLicenseLinkLabel,
              secondaryUrl: _tanzilLicenseUrl,
            ),
            const SizedBox(height: 12),
            _SourceCard(
              title: l10n.quranSourcesTurkishTitle,
              description: l10n.quranSourcesTurkishDescription,
              license: l10n.quranSourcesTurkishLicense,
              linkLabel: l10n.quranSourcesTurkishLinkLabel,
              url: _turkishQuranEncUrl,
              secondaryLinkLabel: l10n.quranSourcesPolicyLinkLabel,
              secondaryUrl: _republishingPolicyUrl,
            ),
            const SizedBox(height: 12),
            _SourceCard(
              title: l10n.quranSourcesEnglishTitle,
              description: l10n.quranSourcesEnglishDescription,
              license: l10n.quranSourcesEnglishLicense,
              linkLabel: l10n.quranSourcesEnglishLinkLabel,
              url: _englishQuranEncUrl,
              secondaryLinkLabel: l10n.quranSourcesPolicyLinkLabel,
              secondaryUrl: _republishingPolicyUrl,
            ),
          ],
        ),
      ),
    );
  }
}

class _SourceCard extends StatelessWidget {
  const _SourceCard({
    required this.title,
    required this.description,
    this.license,
    this.linkLabel,
    this.url,
    this.secondaryLinkLabel,
    this.secondaryUrl,
  });

  final String title;
  final String description;
  final String? license;
  final String? linkLabel;
  final String? url;
  final String? secondaryLinkLabel;
  final String? secondaryUrl;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(description),
            if (license != null) ...[
              const SizedBox(height: 8),
              Text(license!, style: textTheme.bodyMedium),
            ],
            if (url != null && linkLabel != null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: () => _openUrl(context, url!),
                  icon: const Icon(Icons.open_in_new),
                  label: Text(linkLabel!),
                ),
              ),
            if (secondaryUrl != null && secondaryLinkLabel != null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: () => _openUrl(context, secondaryUrl!),
                  icon: const Icon(Icons.open_in_new),
                  label: Text(secondaryLinkLabel!),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _openUrl(BuildContext context, String value) async {
    try {
      final launched = await launchUrl(
        Uri.parse(value),
        mode: LaunchMode.externalApplication,
      );
      if (launched) {
        return;
      }
    } catch (_) {
      // User receives a localized fallback SnackBar below.
    }

    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.l10n.privacyLinkOpenFailed),
        ),
      );
  }
}
