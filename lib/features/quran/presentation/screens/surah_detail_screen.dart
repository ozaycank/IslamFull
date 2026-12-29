import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/privacy/religious_progress_consent_provider.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../../shared/widgets/error_state_widget.dart';
import '../../application/providers/quran_bookmark_provider.dart';
import '../../application/providers/quran_progress_provider.dart';
import '../../application/providers/quran_reader_settings_provider.dart';
import '../../application/providers/quran_translation_provider.dart';
import '../../domain/entities/ayah.dart';
import '../../domain/entities/quran_reading_progress.dart';
import '../../domain/entities/quran_translation.dart';
import '../../domain/entities/surah.dart';
import '../../domain/repositories/quran_repository.dart';
import '../constants/quran_reader_typography.dart';
import '../widgets/quran_ayah_view.dart';
import '../widgets/quran_reader_settings_sheet.dart';
import '../widgets/quran_surah_header.dart';

class SurahDetailScreen extends ConsumerStatefulWidget {
  final int surahNumber;
  final int? jumpToAyah;

  const SurahDetailScreen({
    super.key,
    required this.surahNumber,
    this.jumpToAyah,
  });

  @override
  ConsumerState<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends ConsumerState<SurahDetailScreen> {
  static const Duration _progressSaveDebounce = Duration(milliseconds: 400);

  Surah? _surah;
  bool _hasError = false;
  bool _isLoading = true;
  int _loadGeneration = 0;

  final ItemScrollController _itemScrollController = ItemScrollController();

  int _initialScrollIndex = 0;
  int _highestVisibleAyah = 1;
  Timer? _progressDebounceTimer;
  QuranReadingProgress? _pendingProgress;
  QuranProgressNotifier? _progressNotifier;

  @override
  void initState() {
    super.initState();
    _loadSurahDetail();
  }

  @override
  void dispose() {
    _flushPendingProgress();
    super.dispose();
  }

  void _flushPendingProgress() {
    _progressDebounceTimer?.cancel();
    _progressDebounceTimer = null;

    final pending = _pendingProgress;
    final notifier = _progressNotifier;
    _pendingProgress = null;

    if (pending != null && notifier != null) {
      unawaited(notifier.saveProgress(pending));
    }
  }

  @override
  void didUpdateWidget(covariant SurahDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.surahNumber != widget.surahNumber) {
      _flushPendingProgress();
      setState(() {
        _surah = null;
        _hasError = false;
        _isLoading = true;
        _initialScrollIndex = 0;
        _highestVisibleAyah = 1;
      });
      _loadSurahDetail();
      return;
    }

    if (oldWidget.jumpToAyah != widget.jumpToAyah &&
        widget.jumpToAyah != null &&
        _surah != null) {
      final targetIndex = _resolveInitialScrollIndex(_surah!);
      _initialScrollIndex = targetIndex;
      if (_itemScrollController.isAttached) {
        _itemScrollController.jumpTo(index: targetIndex);
      }
    }
  }

  Future<void> _loadSurahDetail() async {
    final requestGeneration = ++_loadGeneration;

    try {
      final repository = getIt<QuranRepository>();

      final surah = await repository.getSurahDetail(
        widget.surahNumber,
      );

      if (!mounted || requestGeneration != _loadGeneration) {
        return;
      }

      final initialScrollIndex = _resolveInitialScrollIndex(
        surah,
      );

      setState(() {
        _surah = surah;
        _initialScrollIndex = initialScrollIndex;
        _hasError = false;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted || requestGeneration != _loadGeneration) {
        return;
      }

      // Keep technical exception details out of the user interface.
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  Future<void> _retryLoadSurahDetail() async {
    if (!mounted) {
      return;
    }

    setState(() {
      _hasError = false;
      _isLoading = true;
    });

    await _loadSurahDetail();
  }

  int _resolveInitialScrollIndex(
    Surah surah,
  ) {
    final ayahs = surah.ayahs ?? const [];

    if (ayahs.isEmpty) {
      return 0;
    }

    int? targetAyah = widget.jumpToAyah;

    if (targetAyah == null) {
      final progressState = ref.read(
        quranProgressNotifierProvider,
      );

      final lastRead = progressState.lastRead;

      if (lastRead != null && lastRead.surahNumber == widget.surahNumber) {
        targetAyah = lastRead.ayahNumber;
      }
    }

    if (targetAyah == null || targetAyah < 1 || targetAyah > ayahs.length) {
      return 0;
    }

    final showBismillah = widget.surahNumber != 1 && widget.surahNumber != 9;

    // List structure:
    //
    // index 0 = surah header
    // index 1 = bismillah when applicable
    // remaining indexes = ayahs
    // last index = previous/next surah navigation footer
    //
    // Without Bismillah:
    // ayah 1 -> index 1
    //
    // With Bismillah:
    // ayah 1 -> index 2
    return targetAyah + (showBismillah ? 1 : 0);
  }

  void _updateProgress(
    int ayahNumber,
  ) {
    if (!ref.read(religiousProgressConsentProvider).granted) {
      return;
    }

    if (ayahNumber <= _highestVisibleAyah) {
      return;
    }

    _highestVisibleAyah = ayahNumber;

    _pendingProgress = QuranReadingProgress(
      surahNumber: widget.surahNumber,
      ayahNumber: _highestVisibleAyah,
      updatedAt: DateTime.now(),
    );
    _progressNotifier = ref.read(quranProgressNotifierProvider.notifier);

    _progressDebounceTimer?.cancel();
    _progressDebounceTimer = Timer(_progressSaveDebounce, () {
      if (!mounted) {
        return;
      }
      _flushPendingProgress();
    });
  }

  void _showSettingsSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) => const QuranReaderSettingsSheet(),
    );
  }

  static int? _parseAyahNumberInput(String raw) {
    final buffer = StringBuffer();
    for (final codeUnit in raw.trim().codeUnits) {
      if (codeUnit >= 0x0660 && codeUnit <= 0x0669) {
        buffer.writeCharCode(0x30 + (codeUnit - 0x0660));
      } else if (codeUnit >= 0x06F0 && codeUnit <= 0x06F9) {
        buffer.writeCharCode(0x30 + (codeUnit - 0x06F0));
      } else {
        buffer.writeCharCode(codeUnit);
      }
    }
    return int.tryParse(buffer.toString());
  }

  Future<void> _showJumpToAyahDialog(int maxAyah) async {
    final selectedAyah = await showDialog<int>(
      context: context,
      builder: (_) => _JumpToAyahDialog(
        maxAyah: maxAyah,
        parseInput: _parseAyahNumberInput,
      ),
    );

    if (selectedAyah == null || !mounted) {
      return;
    }

    final showBismillah = widget.surahNumber != 1 && widget.surahNumber != 9;
    final targetIndex = selectedAyah + (showBismillah ? 1 : 0);
    if (_itemScrollController.isAttached) {
      unawaited(
        _itemScrollController.scrollTo(
          index: targetIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        ),
      );
    }
  }

  Future<void> _copyAyah({
    required Ayah ayah,
    required QuranTranslation? translation,
    required String surahName,
  }) async {
    final l10n = context.l10n;
    final showTranslation =
        ref.read(quranReaderSettingsNotifierProvider).settings.showTranslation &&
            Localizations.localeOf(context).languageCode != 'ar';

    final buffer = StringBuffer(QuranAyahView.cleanAyahText(ayah));
    if (showTranslation &&
        translation != null &&
        translation.text.trim().isNotEmpty) {
      buffer
        ..writeln()
        ..writeln()
        ..write(translation.text.trim());
    }
    buffer
      ..writeln()
      ..writeln()
      ..write('— $surahName (${widget.surahNumber}:${ayah.numberInSurah})');

    await Clipboard.setData(ClipboardData(text: buffer.toString()));

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.quranAyahCopied),
        ),
      );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            l10n.quranSurahNumber(widget.surahNumber),
          ),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_hasError || _surah == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            l10n.errorStateDefaultTitle,
          ),
        ),
        body: ErrorStateWidget(
          title: l10n.errorStateDefaultTitle,
          message: l10n.generalError,
          retryText: l10n.retryButton,
          onRetry: _retryLoadSurahDetail,
        ),
      );
    }

    final ayahs = _surah!.ayahs ?? [];

    final showBismillah = widget.surahNumber != 1 && widget.surahNumber != 9;
    final hasFooter = ayahs.isNotEmpty;

    final totalItems =
        1 + (showBismillah ? 1 : 0) + ayahs.length + (hasFooter ? 1 : 0);

    final bookmarkState = ref.watch(
      quranBookmarkNotifierProvider,
    );

    final languageCode = l10n.localeName == 'tr' ? 'tr' : 'en';

    final translationAsyncValue = ref.watch(
      quranTranslationProvider(
        (
          surahNumber: widget.surahNumber,
          languageCode: languageCode,
        ),
      ),
    );

    final translationsMap = translationAsyncValue.valueOrNull ?? {};
    final translationIsLoading = translationAsyncValue.isLoading;

    final surahDisplayName = l10n.localeName.startsWith('ar')
        ? _surah!.nameArabic
        : l10n.localeName == 'tr'
            ? _surah!.nameTurkish
            : _surah!.nameTransliteration;

    return Scaffold(
      appBar: AppBar(
        title: Text(surahDisplayName),
        centerTitle: true,
        actions: [
          if (ayahs.isNotEmpty)
            IconButton(
              key: const ValueKey('quranJumpToAyahButton'),
              icon: const Icon(Icons.format_list_numbered_rounded),
              tooltip: l10n.quranJumpToAyah,
              onPressed: () => _showJumpToAyahDialog(ayahs.length),
            ),
          IconButton(
            icon: const Icon(
              Icons.format_size,
            ),
            tooltip: l10n.quranReaderSettings,
            onPressed: _showSettingsSheet,
          ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: QuranReaderTypography.maxReaderWidth,
            ),
            child: ScrollablePositionedList.builder(
              itemScrollController: _itemScrollController,
              initialScrollIndex: _initialScrollIndex,
              itemCount: totalItems,
              itemBuilder: (
                context,
                index,
              ) {
                if (index == 0) {
                  return QuranSurahHeader(
                    surah: _surah!,
                  );
                }

                if (showBismillah && index == 1) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 24,
                    ),
                    child: Text(
                      'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                      style: textTheme.headlineMedium?.copyWith(
                        fontSize: QuranReaderTypography.bismillahFontSize,
                        color: colorScheme.primary,
                      ),
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                if (hasFooter && index == totalItems - 1) {
                  return _SurahNavigationFooter(
                    surahNumber: widget.surahNumber,
                    onNavigateToSurah: (targetSurah) {
                      context.pushReplacement(
                        '${AppRoutes.quran}/surah/$targetSurah',
                      );
                    },
                  );
                }

                final ayahIndex = index - 1 - (showBismillah ? 1 : 0);

                final ayah = ayahs[ayahIndex];

                final isBookmarked = bookmarkState.bookmarks.any(
                  (bookmark) =>
                      bookmark.surahNumber == widget.surahNumber &&
                      bookmark.ayahNumber == ayah.numberInSurah,
                );

                final ayahTranslation = translationsMap[ayah.numberInSurah];

                return VisibilityDetector(
                  key: Key(
                    'ayah-${widget.surahNumber}-${ayah.numberInSurah}',
                  ),
                  onVisibilityChanged: (info) {
                    if (info.visibleFraction > 0.4) {
                      _updateProgress(
                        ayah.numberInSurah,
                      );
                    }
                  },
                  child: QuranAyahView(
                    ayah: ayah,
                    isBookmarked: isBookmarked,
                    translation: ayahTranslation,
                    translationIsLoading: translationIsLoading,
                    onCopy: () => _copyAyah(
                      ayah: ayah,
                      translation: ayahTranslation,
                      surahName: surahDisplayName,
                    ),
                    onBookmarkToggle: () {
                      if (!ref.read(religiousProgressConsentProvider).granted) {
                        // Capture the router while this ayah widget is active.
                        // The SnackBar action can outlive this item and route.
                        final router = GoRouter.of(context);

                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                l10n.quranBookmarkConsentRequired,
                              ),
                              action: SnackBarAction(
                                label: l10n.privacyReligiousProgressAllow,
                                onPressed: () {
                                  router.push(
                                    AppRoutes.privacy,
                                  );
                                },
                              ),
                            ),
                          );
                        return;
                      }

                      ref
                          .read(quranBookmarkNotifierProvider.notifier)
                          .toggleBookmark(
                            surahNumber: widget.surahNumber,
                            ayahNumber: ayah.numberInSurah,
                          );
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _SurahNavigationFooter extends StatelessWidget {
  final int surahNumber;
  final ValueChanged<int> onNavigateToSurah;

  const _SurahNavigationFooter({
    required this.surahNumber,
    required this.onNavigateToSurah,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasPrevious = surahNumber > 1;
    final hasNext = surahNumber < 114;

    if (!hasPrevious && !hasNext) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        runSpacing: AppSpacing.sm,
        spacing: AppSpacing.sm,
        children: [
          if (hasPrevious)
            OutlinedButton.icon(
              key: const ValueKey('quranPreviousSurahButton'),
              onPressed: () => onNavigateToSurah(surahNumber - 1),
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: Text(l10n.quranPreviousSurah),
            ),
          if (hasNext)
            FilledButton.tonalIcon(
              key: const ValueKey('quranNextSurahButton'),
              onPressed: () => onNavigateToSurah(surahNumber + 1),
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: Text(l10n.quranNextSurah),
            ),
        ],
      ),
    );
  }
}

class _JumpToAyahDialog extends StatefulWidget {
  final int maxAyah;
  final int? Function(String raw) parseInput;

  const _JumpToAyahDialog({
    required this.maxAyah,
    required this.parseInput,
  });

  @override
  State<_JumpToAyahDialog> createState() => _JumpToAyahDialogState();
}

class _JumpToAyahDialogState extends State<_JumpToAyahDialog> {
  final TextEditingController _controller = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = context.l10n;
    final parsed = widget.parseInput(_controller.text);
    if (parsed == null || parsed < 1 || parsed > widget.maxAyah) {
      setState(() {
        _errorText = l10n.quranJumpToAyahInvalid(widget.maxAyah);
      });
      return;
    }
    Navigator.of(context).pop(parsed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.quranJumpToAyah),
      content: TextField(
        key: const ValueKey('quranJumpToAyahField'),
        controller: _controller,
        autofocus: true,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.go,
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          hintText: l10n.quranJumpToAyahHint(widget.maxAyah),
          errorText: _errorText,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.activityCancel),
        ),
        FilledButton(
          key: const ValueKey('quranJumpConfirmButton'),
          onPressed: _submit,
          child: Text(l10n.quranJumpGo),
        ),
      ],
    );
  }
}
