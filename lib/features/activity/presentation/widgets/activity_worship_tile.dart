import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/design_system/tokens/app_border_radius.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';

/// A calm, factual 1-tap worship record tile.
///
/// The recorded state indicates only that the user logged the entry; it avoids
/// scores, warning alerts, or punitive visual cues.
class ActivityWorshipTile extends StatelessWidget {
  final String title;
  final IconData? icon;
  final bool isRecorded;
  final bool isDisabled;
  final VoidCallback onTap;
  final AppLocalizations l10n;

  const ActivityWorshipTile({
    super.key,
    required this.title,
    this.icon,
    required this.isRecorded,
    required this.onTap,
    required this.l10n,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final statusText =
        isRecorded ? l10n.activityCompleted : l10n.activityNotRecorded;

    return Semantics(
      container: true,
      button: true,
      enabled: !isDisabled,
      selected: isRecorded,
      label: title,
      value: statusText,
      excludeSemantics: true,
      child: InkWell(
        onTap: isDisabled ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isRecorded
                        ? colorScheme.primaryContainer
                        : colorScheme.surfaceContainerHighest.withValues(
                            alpha: 0.55,
                          ),
                    borderRadius: AppBorderRadius.medium,
                  ),
                  child: Icon(
                    icon,
                    color: isRecorded
                        ? colorScheme.onPrimaryContainer
                        : colorScheme.onSurfaceVariant,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      statusText,
                      style: textTheme.bodySmall?.copyWith(
                        color: isRecorded
                            ? colorScheme.primary
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isRecorded ? colorScheme.primary : Colors.transparent,
                  border: Border.all(
                    color: isRecorded
                        ? colorScheme.primary
                        : colorScheme.outline.withValues(alpha: 0.45),
                    width: 2,
                  ),
                ),
                child: isRecorded
                    ? Icon(
                        Icons.check,
                        size: 17,
                        color: colorScheme.onPrimary,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
