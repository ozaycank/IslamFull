import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/legal_links.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/privacy/local_backup_service.dart';
import '../../../../core/privacy/religious_progress_consent_provider.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../activity/application/activity_provider.dart';
import '../../../elifba/application/elifba_progress_provider.dart';
import '../../../guidance/application/journey_progress_provider.dart';
import '../../../quran/application/providers/quran_bookmark_provider.dart';
import '../../../quran/application/providers/quran_progress_provider.dart';
import '../../../tools/application/salavat_provider.dart';
import '../widgets/legal_section_card.dart';

class PrivacyScreen extends ConsumerWidget {
  const PrivacyScreen({
    super.key,
  });

  Future<void> _openUri(
    BuildContext context,
    Uri uri,
    String errorMessage,
  ) async {
    try {
      final launched = await launchUrl(
        uri,
      );

      if (launched) {
        return;
      }
    } catch (_) {
      // The user receives a localized message below.
    }

    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          errorMessage,
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
  }

  void _showConsentFailure(
    BuildContext context,
  ) {
    _showSnackBar(context, context.l10n.privacyReligiousProgressActionFailed);
  }

  Future<void> _grantReligiousProgress(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final success = await ref
        .read(
          religiousProgressConsentProvider.notifier,
        )
        .grant();

    if (!success && context.mounted) {
      _showConsentFailure(
        context,
      );
    }
  }

  Future<void> _withdrawReligiousProgress(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = context.l10n;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (
        dialogContext,
      ) {
        return AlertDialog(
          title: Text(
            l10n.privacyReligiousProgressWithdrawConfirmTitle,
          ),
          content: Text(
            l10n.privacyReligiousProgressWithdrawConfirmDesc,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(
                dialogContext,
              ).pop(
                false,
              ),
              child: Text(
                MaterialLocalizations.of(
                  dialogContext,
                ).cancelButtonLabel,
              ),
            ),
            FilledButton(
              onPressed: () => Navigator.of(
                dialogContext,
              ).pop(
                true,
              ),
              child: Text(
                l10n.privacyReligiousProgressWithdraw,
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) {
      return;
    }

    final success = await ref
        .read(
          religiousProgressConsentProvider.notifier,
        )
        .withdrawAndDelete();

    if (!success && context.mounted) {
      _showConsentFailure(
        context,
      );
    }
  }

  Future<void> _exportBackup(BuildContext context) async {
    final l10n = context.l10n;
    if (!getIt.isRegistered<SecureStorageService>()) {
      _showConsentFailure(context);
      return;
    }

    final result = await LocalBackupService.exportLocalProgress(
      storage: getIt<SecureStorageService>(),
    );

    if (!context.mounted) {
      return;
    }

    switch (result.status) {
      case LocalBackupExportStatus.consentRequired:
        _showSnackBar(context, l10n.privacyBackupRequiresConsent);
        return;
      case LocalBackupExportStatus.empty:
        _showSnackBar(context, l10n.privacyBackupExportEmpty);
        return;
      case LocalBackupExportStatus.storageError:
        _showConsentFailure(context);
        return;
      case LocalBackupExportStatus.success:
        final payload = result.jsonPayload ?? '';
        await showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(l10n.privacyBackupExportDialogTitle),
            content: SizedBox(
              width: 480,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.privacyBackupSensitiveNotice,
                      style: dialogContext.textTheme.bodySmall?.copyWith(
                        color: dialogContext.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: BoxDecoration(
                        color:
                            dialogContext.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: SelectableText(
                        payload,
                        style: dialogContext.textTheme.bodySmall?.copyWith(
                          fontFamily: 'monospace',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(l10n.activityCancel),
              ),
              FilledButton.icon(
                key: const ValueKey('privacyCopyBackupJsonButton'),
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: payload));
                  if (dialogContext.mounted) {
                    Navigator.of(dialogContext).pop();
                  }
                  if (context.mounted) {
                    _showSnackBar(context, l10n.privacyBackupCopied);
                  }
                },
                icon: const Icon(Icons.copy_rounded, size: 18),
                label: Text(l10n.privacyBackupCopyJson),
              ),
            ],
          ),
        );
    }
  }

  Future<void> _importBackup(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    if (!getIt.isRegistered<SecureStorageService>()) {
      _showConsentFailure(context);
      return;
    }

    final restoredCategories = await showDialog<int>(
      context: context,
      builder: (_) => _ImportBackupDialog(
        storage: getIt<SecureStorageService>(),
      ),
    );

    if (restoredCategories == null || !context.mounted) {
      return;
    }

    // Refresh all locally stored religious-progress providers so restored
    // records are immediately visible without restarting the app.
    ref.invalidate(activityNotifierProvider);
    ref.invalidate(quranBookmarkNotifierProvider);
    ref.invalidate(quranProgressNotifierProvider);
    ref.invalidate(journeyProgressProvider);
    ref.invalidate(elifbaProgressProvider);
    ref.invalidate(salavatNotifierProvider);

    _showSnackBar(context, l10n.privacyBackupImportSuccess(restoredCategories));
  }

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final consentState = ref.watch(
      religiousProgressConsentProvider,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.menuPrivacy,
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 800,
            ),
            child: ListView(
              padding: const EdgeInsets.all(
                AppSpacing.lg,
              ),
              children: [
                LegalSectionCard(
                  icon: Icons.shield_outlined,
                  title: l10n.privacyIntroTitle,
                  description: l10n.privacyIntroDesc,
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.public_outlined,
                  title: l10n.privacyPublicPolicyTitle,
                  description: l10n.privacyPublicPolicyDesc(
                    LegalLinks.privacyContactEmail,
                  ),
                  footer: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      FilledButton.icon(
                        onPressed: () => _openUri(
                          context,
                          LegalLinks.privacyPolicyUriForLanguage(
                            l10n.localeName,
                          ),
                          l10n.privacyLinkOpenFailed,
                        ),
                        icon: const Icon(
                          Icons.open_in_new,
                        ),
                        label: Text(
                          l10n.privacyOpenPolicy,
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _openUri(
                          context,
                          LegalLinks.privacyContactUri,
                          l10n.privacyLinkOpenFailed,
                        ),
                        icon: const Icon(
                          Icons.mail_outline,
                        ),
                        label: Text(
                          l10n.privacyEmailContact,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.storage_outlined,
                  title: l10n.privacyDataTitle,
                  description: l10n.privacyDataDesc,
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.fact_check_outlined,
                  title: l10n.privacyReligiousProgressTitle,
                  description: l10n.privacyReligiousProgressDesc,
                  footer: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (consentState.isLoading)
                        const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      else if (consentState.granted)
                        OutlinedButton.icon(
                          onPressed: consentState.isUpdating
                              ? null
                              : () => _withdrawReligiousProgress(
                                    context,
                                    ref,
                                  ),
                          icon: const Icon(
                            Icons.delete_outline,
                          ),
                          label: Text(
                            l10n.privacyReligiousProgressWithdraw,
                          ),
                        )
                      else
                        FilledButton.icon(
                          onPressed: consentState.isUpdating
                              ? null
                              : () => _grantReligiousProgress(
                                    context,
                                    ref,
                                  ),
                          icon: const Icon(
                            Icons.lock_outline,
                          ),
                          label: Text(
                            l10n.privacyReligiousProgressAllow,
                          ),
                        ),
                      if (consentState.hasError) ...[
                        const SizedBox(
                          height: AppSpacing.sm,
                        ),
                        Text(
                          l10n.privacyReligiousProgressActionFailed,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.error,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.backup_outlined,
                  title: l10n.privacyBackupTitle,
                  description: l10n.privacyBackupDesc,
                  footer: !consentState.granted
                      ? Text(
                          l10n.privacyBackupRequiresConsent,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        )
                      : Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: [
                            OutlinedButton.icon(
                              key: const ValueKey('privacyExportBackupButton'),
                              onPressed: consentState.isUpdating
                                  ? null
                                  : () => _exportBackup(context),
                              icon: const Icon(Icons.upload_file_outlined),
                              label: Text(l10n.privacyBackupExportButton),
                            ),
                            OutlinedButton.icon(
                              key: const ValueKey('privacyImportBackupButton'),
                              onPressed: consentState.isUpdating
                                  ? null
                                  : () => _importBackup(context, ref),
                              icon: const Icon(
                                Icons.download_for_offline_outlined,
                              ),
                              label: Text(l10n.privacyBackupImportButton),
                            ),
                          ],
                        ),
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.location_on_outlined,
                  title: l10n.privacyLocationTitle,
                  description: l10n.privacyLocationDesc,
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.notifications_none_outlined,
                  title: l10n.privacyNotificationsTitle,
                  description: l10n.privacyNotificationsDesc,
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.security_outlined,
                  title: l10n.privacyStorageTitle,
                  description: l10n.privacyStorageDesc,
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.open_in_new_outlined,
                  title: l10n.privacyExternalTitle,
                  description: l10n.privacyExternalDesc,
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.delete_outline,
                  title: l10n.privacyRetentionTitle,
                  description: l10n.privacyRetentionDesc,
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.contact_support_outlined,
                  title: l10n.privacyRightsTitle,
                  description: l10n.privacyRightsDesc,
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.menu_book_outlined,
                  title: l10n.privacyReligiousInfoTitle,
                  description: l10n.privacyReligiousInfoDesc,
                ),
                const SizedBox(
                  height: AppSpacing.md,
                ),
                LegalSectionCard(
                  icon: Icons.policy_outlined,
                  title: l10n.privacyTermsTitle,
                  description: l10n.privacyTermsDesc,
                ),
                const SizedBox(
                  height: AppSpacing.xl,
                ),
                Center(
                  child: Text(
                    l10n.privacyUpdated,
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(
                  height: AppSpacing.xxl,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ImportBackupDialog extends StatefulWidget {
  final SecureStorageService storage;

  const _ImportBackupDialog({
    required this.storage,
  });

  @override
  State<_ImportBackupDialog> createState() => _ImportBackupDialogState();
}

class _ImportBackupDialogState extends State<_ImportBackupDialog> {
  final TextEditingController _controller = TextEditingController();
  bool _isRestoring = false;
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _restore() async {
    if (_isRestoring) {
      return;
    }
    setState(() {
      _isRestoring = true;
      _errorText = null;
    });

    final result = await LocalBackupService.importLocalProgress(
      storage: widget.storage,
      rawJson: _controller.text,
    );

    if (!mounted) {
      return;
    }

    final l10n = context.l10n;
    switch (result.status) {
      case LocalBackupImportStatus.success:
        Navigator.of(context).pop(result.restoredCategoryCount);
        return;
      case LocalBackupImportStatus.consentRequired:
        setState(() {
          _isRestoring = false;
          _errorText = l10n.privacyBackupRequiresConsent;
        });
        return;
      case LocalBackupImportStatus.invalidFormat:
        setState(() {
          _isRestoring = false;
          _errorText = l10n.privacyBackupImportInvalid;
        });
        return;
      case LocalBackupImportStatus.storageError:
        setState(() {
          _isRestoring = false;
          _errorText = l10n.privacyReligiousProgressActionFailed;
        });
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.privacyBackupImportDialogTitle),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: TextField(
            key: const ValueKey('privacyImportBackupField'),
            controller: _controller,
            minLines: 4,
            maxLines: 8,
            autocorrect: false,
            decoration: InputDecoration(
              hintText: l10n.privacyBackupImportHint,
              errorText: _errorText,
              border: const OutlineInputBorder(),
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isRestoring ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.activityCancel),
        ),
        FilledButton(
          key: const ValueKey('privacyImportBackupConfirmButton'),
          onPressed: _isRestoring ? null : _restore,
          child: Text(l10n.privacyBackupImportConfirm),
        ),
      ],
    );
  }
}
