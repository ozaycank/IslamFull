import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';

/// Displays transparent pedagogical scope, original authoring disclosure, and
/// official reference resources consulted for the ElifBa curriculum.
class ElifbaSourcesScreen extends StatelessWidget {
  const ElifbaSourcesScreen({super.key});

  static const String _diyanetElifbaUrl = 'https://kuran.diyanet.gov.tr/elifba';
  static const String _diyanetEgitimUrl =
      'https://egitimhizmetleri.diyanet.gov.tr/Documents/ElifBa%20Kur%27an%20%C3%96%C4%9Freniyorum.pdf';
  static const String _diyanetDijitalUrl =
      'https://dijital.diyanet.gov.tr/Kitaplik/kuran-kursu-kitapligi/tecvidli-kuran-i-kerim-elif-basi?id=445';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.elifbaSourcesTitle),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                Text(
                  l10n.elifbaSourcesIntro,
                  style: textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.elifbaSourcesOriginalTitle,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.elifbaSourcesOriginalDesc,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.elifbaSourcesReferenceTitle,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.elifbaSourcesReferenceDesc,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _ReferenceLinkButton(
                        label: l10n.elifbaSourcesDiyanetPortalLink,
                        url: _diyanetElifbaUrl,
                      ),
                      _ReferenceLinkButton(
                        label: l10n.elifbaSourcesDiyanetPdfLink,
                        url: _diyanetEgitimUrl,
                      ),
                      _ReferenceLinkButton(
                        label: l10n.elifbaSourcesDiyanetDigitalLink,
                        url: _diyanetDijitalUrl,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.elifbaSourcesAudioTitle,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.elifbaSourcesAudioDesc,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReferenceLinkButton extends StatelessWidget {
  final String label;
  final String url;

  const _ReferenceLinkButton({
    required this.label,
    required this.url,
  });

  Future<void> _openUrl(BuildContext context) async {
    try {
      final launched = await launchUrl(
        Uri.parse(url),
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

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton.icon(
        onPressed: () => _openUrl(context),
        icon: const Icon(Icons.open_in_new, size: 18),
        label: Text(label),
      ),
    );
  }
}
