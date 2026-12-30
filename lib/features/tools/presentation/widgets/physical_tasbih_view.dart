import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/design_system/tokens/app_spacing.dart';
import '../../../menu/application/preferences_provider.dart';

/// Tactile 99-bead traditional physical tasbih view with 3D-shaded stone beads,
/// braided cord, turned gold separator beads (durak), and sculpted Ottoman imame.
class PhysicalTasbihView extends ConsumerStatefulWidget {
  const PhysicalTasbihView({super.key});

  @override
  ConsumerState<PhysicalTasbihView> createState() => PhysicalTasbihViewState();
}

class PhysicalTasbihViewState extends ConsumerState<PhysicalTasbihView> {
  late FixedExtentScrollController _scrollController;

  int _scrollIndex = 0;
  int? _activePointerId;
  Offset? _pointerDownPosition;

  // 1 imamah + 33 beads + 1 separator + 33 beads +
  // 1 separator + 33 beads = 102 items.
  static const int _totalListItems = 102;
  static const double _itemExtent = 78;

  @override
  void initState() {
    super.initState();
    _scrollController = FixedExtentScrollController(initialItem: 0);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void resetBeads() {
    setState(() {
      _scrollIndex = 0;
    });
    if (_scrollController.hasClients) {
      _scrollController.jumpToItem(0);
    }
  }

  void _advanceOneBead() {
    if (!_scrollController.hasClients) {
      return;
    }
    _scrollController.animateToItem(
      _scrollIndex + 1,
      duration: const Duration(milliseconds: 145),
      curve: Curves.easeOutCubic,
    );
  }

  void _handlePointerDown(PointerDownEvent event) {
    _activePointerId = event.pointer;
    _pointerDownPosition = event.position;
  }

  void _handlePointerUp(PointerUpEvent event) {
    final downPosition = _pointerDownPosition;
    final pointerMatches = _activePointerId == event.pointer;
    _activePointerId = null;
    _pointerDownPosition = null;

    if (!pointerMatches || downPosition == null) {
      return;
    }

    if ((event.position - downPosition).distance < 12.0) {
      Future.microtask(() {
        if (mounted) {
          _advanceOneBead();
        }
      });
    }
  }

  void _handlePointerCancel(PointerCancelEvent event) {
    if (_activePointerId == event.pointer) {
      _activePointerId = null;
      _pointerDownPosition = null;
    }
  }

  void _onSelectedItemChanged(int index) {
    setState(() {
      _scrollIndex = index;
    });

    final useHaptic = ref.read(hapticFeedbackProvider);
    if (!useHaptic) {
      return;
    }

    final normalizedIndex = index % _totalListItems;

    // Give stronger tactile feedback at the imamah and gold separator beads.
    if (normalizedIndex == 0 ||
        normalizedIndex == 34 ||
        normalizedIndex == 68) {
      HapticFeedback.heavyImpact();
    } else {
      HapticFeedback.selectionClick();
    }
  }

  _BeadPalette _resolvePalette(ThemeData theme) {
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    if (isDark) {
      return _BeadPalette(
        beadHighlight: const Color(0xFFD6F2E4),
        beadLight:
            Color.lerp(colorScheme.primary, const Color(0xFF42A883), 0.45)!,
        beadBase:
            Color.lerp(colorScheme.primary, const Color(0xFF14533E), 0.52)!,
        beadDeep: const Color(0xFF07261C),
        beadRimBounce: const Color(0xFF3E8E72).withValues(alpha: 0.42),
        metalBright: const Color(0xFFF6DE9C),
        metalBase: const Color(0xFFC89C3E),
        metalDark: const Color(0xFF6B4C12),
        cordMain: const Color(0xFFAE9058),
        cordHighlight: const Color(0xFFE7CE92),
        cordShadow: Colors.black.withValues(alpha: 0.55),
        dropShadow: Colors.black.withValues(alpha: 0.52),
        tasselLight: const Color(0xFFD3AF5C),
        tasselDark: const Color(0xFF7B5A1C),
      );
    }

    return _BeadPalette(
      beadHighlight: const Color(0xFFF4FBF7),
      beadLight:
          Color.lerp(colorScheme.primary, const Color(0xFF3A9475), 0.35)!,
      beadBase: Color.lerp(colorScheme.primary, const Color(0xFF0E4D3A), 0.35)!,
      beadDeep: const Color(0xFF072A20),
      beadRimBounce: const Color(0xFF6AC2A2).withValues(alpha: 0.38),
      metalBright: const Color(0xFFF7E4AA),
      metalBase: const Color(0xFFC4922F),
      metalDark: const Color(0xFF6E4B0F),
      cordMain: const Color(0xFF8C6E3B),
      cordHighlight: const Color(0xFFD7BA7E),
      cordShadow: Colors.black.withValues(alpha: 0.24),
      dropShadow: Colors.black.withValues(alpha: 0.30),
      tasselLight: const Color(0xFFC99B3E),
      tasselDark: const Color(0xFF6E4F16),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final l10n = context.l10n;
    final palette = _resolvePalette(theme);

    final normalizedIndex = _scrollIndex % _totalListItems;

    String statusText;
    String subText;
    String? arabicPhrase;

    if (normalizedIndex == 0) {
      statusText = l10n.tasbihPhysicalStart;
      subText = l10n.tasbihPhysicalStartHint;
    } else if (normalizedIndex == 34 || normalizedIndex == 68) {
      statusText = l10n.tasbihPhysicalSeparator;
      subText = l10n.tasbihPhysicalContinue;
    } else {
      int totalCount;
      int segmentCount;
      String dhikrName;

      if (normalizedIndex <= 33) {
        totalCount = normalizedIndex;
        segmentCount = normalizedIndex;
        dhikrName = l10n.tasbihDhikrSubhanallah;
        arabicPhrase = 'سُبْحَانَ اللَّهِ';
      } else if (normalizedIndex <= 67) {
        totalCount = normalizedIndex - 1;
        segmentCount = normalizedIndex - 34;
        dhikrName = l10n.tasbihDhikrAlhamdulillah;
        arabicPhrase = 'الْحَمْدُ لِلَّهِ';
      } else {
        totalCount = normalizedIndex - 2;
        segmentCount = normalizedIndex - 68;
        dhikrName = l10n.tasbihDhikrAllahuAkbar;
        arabicPhrase = 'اللَّهُ أَكْبَرُ';
      }

      statusText = l10n.tasbihTotalProgress(totalCount, 99);
      subText = l10n.tasbihSegmentProgress(
        dhikrName,
        segmentCount,
      );
    }

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Column(
              children: [
                Text(
                  statusText,
                  textAlign: TextAlign.center,
                  style: textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subText,
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (arabicPhrase != null) ...[
                  const SizedBox(height: 4),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      arabicPhrase,
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final stageWidth = math.min(constraints.maxWidth, 320.0);
                return Center(
                  child: SizedBox(
                    width: stageWidth,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Subtle radial backdrop glow behind the active bead.
                        IgnorePointer(
                          child: Container(
                            width: 170,
                            height: 170,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  colorScheme.primary.withValues(alpha: 0.12),
                                  colorScheme.primary.withValues(alpha: 0.0),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Braided silk/nylon cord aligned through the bead arc.
                        IgnorePointer(
                          child: CustomPaint(
                            size: Size(stageWidth, constraints.maxHeight),
                            painter: _BraidedTasbihCordPainter(
                              palette: palette,
                            ),
                          ),
                        ),
                        // Interactive tactile wheel (supports both swipe and tap).
                        Listener(
                          key: const ValueKey('physicalTasbihTapArea'),
                          behavior: HitTestBehavior.translucent,
                          onPointerDown: _handlePointerDown,
                          onPointerUp: _handlePointerUp,
                          onPointerCancel: _handlePointerCancel,
                          child: ListWheelScrollView.useDelegate(
                            controller: _scrollController,
                            itemExtent: _itemExtent,
                            diameterRatio: 2.35,
                            offAxisFraction: 0.14,
                            squeeze: 1.04,
                            physics: const FixedExtentScrollPhysics(),
                            onSelectedItemChanged: _onSelectedItemChanged,
                            childDelegate: ListWheelChildBuilderDelegate(
                              builder: (context, index) {
                                final itemPosition = index % _totalListItems;
                                final isSelected = index == _scrollIndex;

                                if (itemPosition == 0) {
                                  return _buildImamah(palette, isSelected);
                                } else if (itemPosition == 34 ||
                                    itemPosition == 68) {
                                  return _buildSeparator(palette, isSelected);
                                } else {
                                  return _buildBead(
                                    palette,
                                    itemPosition,
                                    isSelected,
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                        // Minimalist side alignment ticks marking the counted bead.
                        IgnorePointer(
                          child: SizedBox(
                            width: 146,
                            height: _itemExtent,
                            child: CustomPaint(
                              painter: _ActiveBeadGuidePainter(
                                accentColor:
                                    palette.metalBase.withValues(alpha: 0.72),
                                haloColor:
                                    colorScheme.primary.withValues(alpha: 0.16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              top: AppSpacing.xs,
              bottom: AppSpacing.md,
            ),
            child: Text(
              l10n.tasbihPhysicalTapHint,
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBead(_BeadPalette palette, int itemPosition, bool isSelected) {
    // Subtle natural variation across beads so the strand feels handcrafted.
    final warmShift = ((itemPosition * 7) % 5) / 100.0;
    return Center(
      child: SizedBox(
        width: 72,
        height: 76,
        child: CustomPaint(
          painter: _TasbihBeadPainter(
            palette: palette,
            isSelected: isSelected,
            naturalTintOffset: warmShift,
          ),
        ),
      ),
    );
  }

  Widget _buildSeparator(_BeadPalette palette, bool isSelected) {
    return Center(
      child: SizedBox(
        width: 78,
        height: 44,
        child: CustomPaint(
          painter: _TasbihSeparatorPainter(
            palette: palette,
            isSelected: isSelected,
          ),
        ),
      ),
    );
  }

  Widget _buildImamah(_BeadPalette palette, bool isSelected) {
    return Center(
      child: SizedBox(
        width: 76,
        height: 78,
        child: CustomPaint(
          painter: _TasbihImamahPainter(
            palette: palette,
            isSelected: isSelected,
          ),
        ),
      ),
    );
  }
}

class _BeadPalette {
  final Color beadHighlight;
  final Color beadLight;
  final Color beadBase;
  final Color beadDeep;
  final Color beadRimBounce;
  final Color metalBright;
  final Color metalBase;
  final Color metalDark;
  final Color cordMain;
  final Color cordHighlight;
  final Color cordShadow;
  final Color dropShadow;
  final Color tasselLight;
  final Color tasselDark;

  const _BeadPalette({
    required this.beadHighlight,
    required this.beadLight,
    required this.beadBase,
    required this.beadDeep,
    required this.beadRimBounce,
    required this.metalBright,
    required this.metalBase,
    required this.metalDark,
    required this.cordMain,
    required this.cordHighlight,
    required this.cordShadow,
    required this.dropShadow,
    required this.tasselLight,
    required this.tasselDark,
  });
}

/// Paints a traditional polished oval/barley-cut (arpa kesim) tasbih bead with
/// directional specular lighting, ambient rim bounce, drop shadow, and top/bottom
/// cord collar spacers.
class _TasbihBeadPainter extends CustomPainter {
  final _BeadPalette palette;
  final bool isSelected;
  final double naturalTintOffset;

  const _TasbihBeadPainter({
    required this.palette,
    required this.isSelected,
    required this.naturalTintOffset,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // Subtle cord stub protruding from top & bottom poles for strand continuity.
    final cordPaint = Paint()
      ..color = palette.cordMain
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(cx, 0), Offset(cx, 12), cordPaint);
    canvas.drawLine(
      Offset(cx, size.height - 12),
      Offset(cx, size.height),
      cordPaint,
    );

    final beadWidth = isSelected ? 54.0 : 50.0;
    final beadHeight = isSelected ? 60.0 : 56.0;
    final beadRect = Rect.fromCenter(
      center: Offset(cx, cy),
      width: beadWidth,
      height: beadHeight,
    );

    // Soft ambient shadow behind & slightly below bead.
    final shadowPath = Path()..addOval(beadRect.shift(const Offset(2.5, 4.5)));
    canvas.drawPath(
      shadowPath,
      Paint()
        ..color = palette.dropShadow
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );

    // Active selection subtle golden halo.
    if (isSelected) {
      canvas.drawOval(
        beadRect.inflate(2.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..color = palette.metalBase.withValues(alpha: 0.65),
      );
    }

    // Core 3D stone/ceramic radial shading.
    final litColor = Color.lerp(
      palette.beadLight,
      palette.metalBright,
      naturalTintOffset,
    )!;
    final bodyPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.38, -0.42),
        radius: 1.05,
        colors: [
          palette.beadHighlight,
          litColor,
          palette.beadBase,
          palette.beadDeep,
        ],
        stops: const [0.0, 0.24, 0.66, 1.0],
      ).createShader(beadRect);
    canvas.drawOval(beadRect, bodyPaint);

    // Subtle bottom-right bounce light (translucent jade/agate rim glow).
    final bouncePaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.55, 0.62),
        radius: 0.7,
        colors: [
          palette.beadRimBounce,
          palette.beadRimBounce.withValues(alpha: 0.0),
        ],
      ).createShader(beadRect);
    canvas.drawOval(beadRect, bouncePaint);

    // Subtle horizontal stone vein / polished sheen across mid-body.
    canvas.save();
    canvas.clipPath(Path()..addOval(beadRect));
    final sheenRect = Rect.fromCenter(
      center: Offset(cx - 2, cy - beadHeight * 0.12),
      width: beadWidth * 0.82,
      height: beadHeight * 0.18,
    );
    canvas.drawOval(
      sheenRect,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.08)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.restore();

    // Primary crisp upper-left glossy specular highlight.
    canvas.save();
    canvas.translate(cx - beadWidth * 0.21, cy - beadHeight * 0.22);
    canvas.rotate(-0.48);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: beadWidth * 0.22,
        height: beadHeight * 0.12,
      ),
      Paint()
        ..color = Colors.white.withValues(alpha: isSelected ? 0.68 : 0.56)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.6),
    );
    // Pinpoint specular glint.
    canvas.drawCircle(
      const Offset(-1.2, -0.8),
      2.1,
      Paint()..color = Colors.white.withValues(alpha: 0.88),
    );
    canvas.restore();

    // Metallic drill-hole collar rings at top & bottom poles.
    _drawCollarRing(canvas, Offset(cx, beadRect.top + 1.2), 13.0, 4.4);
    _drawCollarRing(canvas, Offset(cx, beadRect.bottom - 1.2), 13.0, 4.4);
  }

  void _drawCollarRing(
    Canvas canvas,
    Offset center,
    double width,
    double height,
  ) {
    final rect = Rect.fromCenter(center: center, width: width, height: height);
    final metalPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          palette.metalDark,
          palette.metalBright,
          palette.metalBase,
          palette.metalDark,
        ],
        stops: const [0.0, 0.35, 0.7, 1.0],
      ).createShader(rect);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(2.5)),
      metalPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _TasbihBeadPainter oldDelegate) {
    return oldDelegate.isSelected != isSelected ||
        oldDelegate.palette.beadBase != palette.beadBase ||
        oldDelegate.naturalTintOffset != naturalTintOffset;
  }
}

/// Paints an ornate turned gold/brass separator bead (durak / nişane) placed
/// after every 33 beads.
class _TasbihSeparatorPainter extends CustomPainter {
  final _BeadPalette palette;
  final bool isSelected;

  const _TasbihSeparatorPainter({
    required this.palette,
    required this.isSelected,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final cordPaint = Paint()
      ..color = palette.cordMain
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(cx, 0), Offset(cx, size.height), cordPaint);

    // Turned biconical gold separator disc.
    final discWidth = isSelected ? 64.0 : 58.0;
    final discHeight = isSelected ? 20.0 : 18.0;
    final discPath = Path()
      ..moveTo(cx - discWidth / 2, cy)
      ..quadraticBezierTo(
        cx - discWidth * 0.25,
        cy - discHeight * 0.65,
        cx,
        cy - discHeight / 2,
      )
      ..quadraticBezierTo(
        cx + discWidth * 0.25,
        cy - discHeight * 0.65,
        cx + discWidth / 2,
        cy,
      )
      ..quadraticBezierTo(
        cx + discWidth * 0.25,
        cy + discHeight * 0.65,
        cx,
        cy + discHeight / 2,
      )
      ..quadraticBezierTo(
        cx - discWidth * 0.25,
        cy + discHeight * 0.65,
        cx - discWidth / 2,
        cy,
      )
      ..close();

    // Drop shadow.
    canvas.drawPath(
      discPath.shift(const Offset(1.5, 3.0)),
      Paint()
        ..color = palette.dropShadow
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );

    final bounds = Rect.fromCenter(
      center: Offset(cx, cy),
      width: discWidth,
      height: discHeight,
    );
    final metalPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          palette.metalDark,
          palette.metalBase,
          palette.metalBright,
          palette.metalBase,
          palette.metalDark,
        ],
        stops: const [0.0, 0.24, 0.48, 0.76, 1.0],
      ).createShader(bounds);
    canvas.drawPath(discPath, metalPaint);

    // Fine engraved center ridge highlight.
    canvas.drawLine(
      Offset(cx - discWidth * 0.40, cy - 0.5),
      Offset(cx + discWidth * 0.40, cy - 0.5),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.45)
        ..strokeWidth = 1.2,
    );

    // Upper & lower micro spacer rings.
    for (final dy in <double>[-discHeight / 2 - 3.0, discHeight / 2 + 3.0]) {
      final capRect = Rect.fromCenter(
        center: Offset(cx, cy + dy),
        width: 18,
        height: 5,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(capRect, const Radius.circular(2.5)),
        metalPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _TasbihSeparatorPainter oldDelegate) {
    return oldDelegate.isSelected != isSelected ||
        oldDelegate.palette.metalBase != palette.metalBase;
  }
}

/// Paints a traditional Ottoman tapered imame (headpiece) with gold rings and
/// silky fanned tassel strands.
class _TasbihImamahPainter extends CustomPainter {
  final _BeadPalette palette;
  final bool isSelected;

  const _TasbihImamahPainter({
    required this.palette,
    required this.isSelected,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;

    // Top braided cord entering the imame.
    canvas.drawLine(
      Offset(cx, 0),
      Offset(cx, 10),
      Paint()
        ..color = palette.cordMain
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round,
    );

    // Tapered sculptural imame spindle silhouette.
    final spindlePath = Path()
      ..moveTo(cx - 10, 10)
      ..cubicTo(cx - 14, 24, cx - 12, 39, cx - 7.5, 50)
      ..lineTo(cx + 7.5, 50)
      ..cubicTo(cx + 12, 39, cx + 14, 24, cx + 10, 10)
      ..close();

    // Soft cast shadow.
    canvas.drawPath(
      spindlePath.shift(const Offset(2.0, 3.5)),
      Paint()
        ..color = palette.dropShadow
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );

    // 3D cylindrical stone shading along the imame body.
    final spindleBounds = Rect.fromLTRB(cx - 14, 10, cx + 14, 50);
    canvas.drawPath(
      spindlePath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            palette.beadDeep,
            palette.beadBase,
            palette.beadHighlight,
            palette.beadLight,
            palette.beadDeep,
          ],
          stops: const [0.0, 0.25, 0.42, 0.65, 1.0],
        ).createShader(spindleBounds),
    );

    // Longitudinal glossy highlight along spindle.
    canvas.drawLine(
      Offset(cx - 3.0, 14),
      Offset(cx - 2.2, 46),
      Paint()
        ..color = Colors.white.withValues(alpha: isSelected ? 0.55 : 0.42)
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
    );

    // Decorative turned gold rings (düğüm & tepelik).
    final goldRingPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          palette.metalDark,
          palette.metalBright,
          palette.metalBase,
          palette.metalDark,
        ],
      ).createShader(Rect.fromLTWH(cx - 14, 0, 28, size.height));

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, 10.5), width: 22, height: 5),
        const Radius.circular(2.5),
      ),
      goldRingPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, 49.5), width: 18, height: 5),
        const Radius.circular(2.5),
      ),
      goldRingPaint,
    );
    canvas.drawCircle(
      Offset(cx, 55.5),
      5.0,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.35),
          colors: [palette.metalBright, palette.metalBase, palette.metalDark],
        ).createShader(
          Rect.fromCircle(center: Offset(cx, 55.5), radius: 5.0),
        ),
    );

    // Silky fanned tassel strands hanging neatly from the cap.
    const strandOffsets = <double>[-11, -7, -3.5, 0, 3.5, 7, 11];
    for (var i = 0; i < strandOffsets.length; i++) {
      final dx = strandOffsets[i];
      final strandPaint = Paint()
        ..color = i.isEven ? palette.tasselLight : palette.tasselDark
        ..strokeWidth = 1.9
        ..strokeCap = StrokeCap.round;
      final strandPath = Path()
        ..moveTo(cx + dx * 0.25, 59)
        ..quadraticBezierTo(cx + dx * 0.72, 67, cx + dx, 75.5);
      canvas.drawPath(strandPath, strandPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TasbihImamahPainter oldDelegate) {
    return oldDelegate.isSelected != isSelected ||
        oldDelegate.palette.beadBase != palette.beadBase;
  }
}

/// Draws a curved dual-tone braided cord smoothly passing behind the bead wheel.
class _BraidedTasbihCordPainter extends CustomPainter {
  final _BeadPalette palette;

  const _BraidedTasbihCordPainter({required this.palette});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;

    // Subtle arc closely aligned with offAxisFraction: 0.14 of ListWheelScrollView.
    final path = Path()
      ..moveTo(cx - 10, 0)
      ..quadraticBezierTo(
        cx + 8,
        size.height * 0.5,
        cx - 10,
        size.height,
      );

    // Soft cast shadow under cord.
    canvas.drawPath(
      path.shift(const Offset(2.0, 1.5)),
      Paint()
        ..color = palette.cordShadow
        ..strokeWidth = 5.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5),
    );

    // Base cord body.
    canvas.drawPath(
      path,
      Paint()
        ..color = palette.cordMain
        ..strokeWidth = 4.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Fine braided highlight weave along the cord path.
    final metrics = path.computeMetrics();
    final weavePaint = Paint()
      ..color = palette.cordHighlight.withValues(alpha: 0.72)
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (final metric in metrics) {
      for (double dist = 4; dist < metric.length; dist += 10) {
        final segment = metric.extractPath(
          dist,
          math.min(dist + 4.5, metric.length),
        );
        canvas.drawPath(segment, weavePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BraidedTasbihCordPainter oldDelegate) {
    return oldDelegate.palette.cordMain != palette.cordMain;
  }
}

/// Minimalist side indicator ticks framing the currently active center bead.
class _ActiveBeadGuidePainter extends CustomPainter {
  final Color accentColor;
  final Color haloColor;

  const _ActiveBeadGuidePainter({
    required this.accentColor,
    required this.haloColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cy = size.height / 2;

    // Soft center horizontal pill wash.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(size.width / 2, cy),
          width: size.width - 18,
          height: size.height - 6,
        ),
        const Radius.circular(36),
      ),
      Paint()..color = haloColor,
    );

    // Crisp left & right gold pointer chevrons/ticks.
    final tickPaint = Paint()
      ..color = accentColor
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(6, cy), Offset(22, cy), tickPaint);
    canvas.drawCircle(Offset(25, cy), 2.5, Paint()..color = accentColor);

    canvas.drawLine(
      Offset(size.width - 22, cy),
      Offset(size.width - 6, cy),
      tickPaint,
    );
    canvas.drawCircle(
      Offset(size.width - 25, cy),
      2.5,
      Paint()..color = accentColor,
    );
  }

  @override
  bool shouldRepaint(covariant _ActiveBeadGuidePainter oldDelegate) {
    return oldDelegate.accentColor != accentColor ||
        oldDelegate.haloColor != haloColor;
  }
}
