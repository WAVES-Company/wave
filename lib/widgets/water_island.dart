import 'dart:math';
import 'dart:ui' show ImageFilter, lerpDouble;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/storage/secure.dart';

const double _kPanelRadius = 34;
const double _kPanelMinHeight = 108;

class _IslandPanel extends StatelessWidget {
  final Animation<double> animation;
  final Widget child;
  final Offset recoilOffset;
  final double recoilScaleX;
  final double recoilScaleY;
  final double shimmerProgress;
  final double accentGlow;
  final bool clipContent;
  final bool useSpring;

  const _IslandPanel({
    required this.animation,
    required this.child,
    this.recoilOffset = Offset.zero,
    this.recoilScaleX = 1.0,
    this.recoilScaleY = 1.0,
    this.shimmerProgress = 0.0,
    this.accentGlow = 0.0,
    this.clipContent = true,
    this.useSpring = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final topInset = MediaQuery.of(context).padding.top;

    final slideAnimation = useSpring
        ? CurvedAnimation(
            parent: animation,
            curve: const Cubic(0.18, 1.18, 0.30, 1.0),
            reverseCurve: Curves.easeInCubic,
          )
        : animation;

    final scaleAnimation = useSpring
        ? CurvedAnimation(
            parent: animation,
            curve: const Cubic(0.18, 1.15, 0.30, 1.0),
            reverseCurve: Curves.easeInCubic,
          )
        : animation;

    final slide = Tween<Offset>(
      begin: const Offset(0, -1.45),
      end: Offset.zero,
    ).animate(slideAnimation);

    final scale = Tween<double>(
      begin: useSpring ? 0.88 : 0.92,
      end: 1.0,
    ).animate(scaleAnimation);

    final fade = CurvedAnimation(
      parent: animation,
      curve: Interval(0.0, useSpring ? 0.52 : 0.7, curve: Curves.easeOut),
    );

    final glow = accentGlow.clamp(0.0, 1.0);
    final baseBorderColor = Colors.white.withValues(alpha: isDark ? 0.24 : 0.62);
    final borderColor = Color.lerp(
      baseBorderColor,
      const Color(0xFFFF8400).withValues(alpha: isDark ? 0.78 : 0.82),
      glow * 0.75,
    )!;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, topInset + 8, 16, 0),
      child: SlideTransition(
        position: slide,
        child: FadeTransition(
          opacity: fade,
          child: ScaleTransition(
            scale: scale,
            alignment: Alignment.topCenter,
            child: Transform.translate(
              offset: recoilOffset,
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.diagonal3Values(
                  recoilScaleX,
                  recoilScaleY,
                  1.0,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(_kPanelRadius),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withValues(alpha: isDark ? 0.48 : 0.18),
                        blurRadius: 28,
                        offset: const Offset(0, 12),
                      ),
                      if (glow > 0.01)
                        BoxShadow(
                          color: const Color(0xFFFF8400).withValues(
                            alpha: glow * (isDark ? 0.42 : 0.30),
                          ),
                          blurRadius: 34,
                          spreadRadius: 1,
                        ),
                    ],
                  ),
                  child: Stack(
                    clipBehavior: clipContent ? Clip.hardEdge : Clip.none,
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(_kPanelRadius),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(_kPanelRadius),
                                    color: Theme.of(context)
                                        .cardColor
                                        .withValues(alpha: isDark ? 0.85 : 0.93),
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: isDark
                                          ? [
                                              Colors.white
                                                  .withValues(alpha: 0.16),
                                              Colors.white
                                                  .withValues(alpha: 0.04),
                                            ]
                                          : [
                                              Colors.white
                                                  .withValues(alpha: 0.82),
                                              Colors.white
                                                  .withValues(alpha: 0.42),
                                            ],
                                    ),
                                    border: Border.all(
                                      color: borderColor,
                                      width: 1.0 + glow * 0.65,
                                    ),
                                  ),
                                ),
                                if (shimmerProgress > 0.0 &&
                                    shimmerProgress < 1.0)
                                  IgnorePointer(
                                    child: CustomPaint(
                                      painter: _ShimmerPainter(
                                        progress: shimmerProgress,
                                        isDark: isDark,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        constraints:
                            const BoxConstraints(minHeight: _kPanelMinHeight),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        child: child,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ShimmerPainter extends CustomPainter {
  final double progress;
  final bool isDark;

  _ShimmerPainter({required this.progress, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final eased = Curves.easeInOutCubic.transform(progress);
    final bandWidth = size.width * 0.36;
    final slant = size.height * 0.55;
    final startX = -bandWidth - slant;
    final endX = size.width + bandWidth;
    final centerX = lerpDouble(startX, endX, eased)!;

    final rect = Rect.fromLTWH(
      centerX - bandWidth / 2,
      0,
      bandWidth,
      size.height,
    );

    final path = Path()
      ..moveTo(rect.left + slant, 0)
      ..lineTo(rect.right + slant, 0)
      ..lineTo(rect.right, size.height)
      ..lineTo(rect.left, size.height)
      ..close();

    final alpha = sin(progress * pi).clamp(0.0, 1.0);
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          const Color(0xFFFFB74D).withValues(alpha: 0.0),
          const Color(0xFFFFB74D)
              .withValues(alpha: (isDark ? 0.16 : 0.24) * alpha),
          Colors.white.withValues(alpha: (isDark ? 0.14 : 0.28) * alpha),
          const Color(0xFFFFB74D).withValues(alpha: 0.0),
        ],
        stops: const [0.0, 0.38, 0.62, 1.0],
      ).createShader(rect);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ShimmerPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isDark != isDark;
}


class DynamicIslandStreak {
  static Future<void> show(
    BuildContext context, {
    required int oldStreak,
    required int newStreak,
    String? emoji,
    bool showStreakText = true,
  }) async {
    if (!await SecureStorageService.isSubscribed()) {
      debugPrint('[DynamicIsland] skipped: no subscription');
      return;
    }
    if (!context.mounted) return;

    debugPrint('[DynamicIsland] show() called: $oldStreak -> $newStreak');
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => DynamicIslandWidget(
        oldStreak: oldStreak,
        newStreak: newStreak,
        emoji: emoji,
        showStreakText: showStreakText,
        enableScrim: true,
        onDismissed: () => overlayEntry.remove(),
      ),
    );

    overlay.insert(overlayEntry);
  }

  static OverlayEntry showCustom(
    BuildContext context, {
    required GlobalKey<DynamicIslandWidgetState> key,
    String? emoji,
    bool showStreakText = false,
    VoidCallback? onTap,
  }) {
    debugPrint('[DynamicIsland] showCustom() called');
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => DynamicIslandWidget(
        key: key,
        oldStreak: 0,
        newStreak: 0,
        emoji: emoji,
        showStreakText: showStreakText,
        enableScrim: false,
        onTap: onTap,
        onDismissed: () => overlayEntry.remove(),
      ),
    );

    overlay.insert(overlayEntry);
    return overlayEntry;
  }
}

class DynamicIslandWidget extends StatefulWidget {
  final int oldStreak;
  final int newStreak;
  final String? emoji;
  final bool showStreakText;
  final bool enableScrim;
  final VoidCallback? onTap;
  final VoidCallback onDismissed;

  const DynamicIslandWidget({
    super.key,
    required this.oldStreak,
    required this.newStreak,
    this.emoji,
    this.showStreakText = true,
    this.enableScrim = true,
    this.onTap,
    required this.onDismissed,
  });

  @override
  State<DynamicIslandWidget> createState() => DynamicIslandWidgetState();
}

class DynamicIslandWidgetState extends State<DynamicIslandWidget>
    with TickerProviderStateMixin {
  late AnimationController _panelController;
  late Animation<double> _scrimAnimation;
  late AnimationController _landController;
  late AnimationController _countController;
  late AnimationController _idleController;

  String? _currentEmoji;
  bool _isDismissing = false;
  bool _impactHapticFired = false;
  bool _countHapticFired = false;
  static const double _impactAt = 0.42;

  @override
  void initState() {
    super.initState();
    _currentEmoji = widget.emoji;
    debugPrint('[DynamicIsland] widget is created');

    _panelController = AnimationController(
      duration: const Duration(milliseconds: 480),
      reverseDuration: const Duration(milliseconds: 340),
      vsync: this,
    );

    _scrimAnimation = CurvedAnimation(
      parent: _panelController,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );

    _landController = AnimationController(
      duration: const Duration(milliseconds: 760),
      vsync: this,
    )..addListener(() {
        if (!_impactHapticFired &&
            widget.showStreakText &&
            _landController.value >= _impactAt) {
          _impactHapticFired = true;
          HapticFeedback.mediumImpact();
        }
      });

    _countController = AnimationController(
      duration: const Duration(milliseconds: 720),
      vsync: this,
    )..addListener(() {
        if (!_countHapticFired && _countController.value >= 0.30) {
          _countHapticFired = true;
          HapticFeedback.lightImpact();
        }
      });

    _idleController = AnimationController(
      duration: const Duration(milliseconds: 2200),
      vsync: this,
    );

    _startAnimationSequence();
  }

  void updateEmoji(String emoji) {
    if (!mounted) return;
    final changed = _currentEmoji != emoji;
    setState(() {
      _currentEmoji = emoji;
    });
    if (changed && !_isDismissing) {
      if (!_idleController.isAnimating) {
        _idleController.repeat();
      }
      _impactHapticFired = false;
      _landController.forward(from: 0);
    }
  }

  Future<void> dismiss() async {
    if (!mounted || _isDismissing) return;
    _isDismissing = true;
    _idleController.stop();
    await _panelController.reverse();
    if (mounted) {
      widget.onDismissed();
    }
  }

  Future<void> _startAnimationSequence() async {
    _panelController.forward();

    await Future.delayed(const Duration(milliseconds: 140));
    if (!mounted || _isDismissing) return;

    final hasEmoji = _currentEmoji != null && _currentEmoji!.isNotEmpty;

    if (hasEmoji) {
      _idleController.repeat();
      final landing = _landController.forward(from: 0);

      if (!widget.showStreakText) return;

      await Future.delayed(const Duration(milliseconds: 380));
      if (!mounted || _isDismissing) return;

      final counting = _countController.forward(from: 0);
      await Future.wait([landing, counting]);
    } else {
      if (!widget.showStreakText) return;
      await Future.delayed(const Duration(milliseconds: 180));
      if (!mounted || _isDismissing) return;
      await _countController.forward(from: 0);
    }

    if (!mounted || _isDismissing) return;

    await Future.delayed(const Duration(milliseconds: 2400));
    if (mounted && !_isDismissing) {
      await dismiss();
    }
  }

  @override
  void dispose() {
    _panelController.dispose();
    _landController.dispose();
    _countController.dispose();
    _idleController.dispose();
    super.dispose();
  }

  Widget _buildEmoji() {
    final emoji = _currentEmoji;
    if (emoji == null || emoji.isEmpty) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: Listenable.merge([_landController, _idleController]),
      builder: (context, _) {
        final t = _landController.value;
        final idlePhase = _idleController.value * 2 * pi;

        double dy = 0.0;
        double opacity = 1.0;
        double scaleX = 1.0;
        double scaleY = 1.0;
        double rotation = 0.0;
        double glow = 0.0;
        double sparks = 0.0;
        double idleMix = 0.0;

        if (_landController.status == AnimationStatus.dismissed) {
          dy = -92;
          opacity = 0.0;
          scaleX = 0.85;
          scaleY = 1.15;
        } else if (t < _impactAt) {
          final p = t / _impactAt;
          final k = Curves.easeInQuad.transform(p);
          dy = -92.0 * (1.0 - k);
          opacity = (p / 0.25).clamp(0.0, 1.0);
          scaleY = 1.0 + 0.24 * p;
          scaleX = 1.0 - 0.15 * p;
          rotation = -0.16 * (1.0 - k);
        } else {
          final k = ((t - _impactAt) / (1.0 - _impactAt)).clamp(0.0, 1.0);
          if (k < 0.18) {
            final u = Curves.easeOut.transform(k / 0.18);
            scaleX = lerpDouble(0.85, 1.28, u)!;
            scaleY = lerpDouble(1.24, 0.70, u)!;
            dy = 0.0;
            rotation = 0.0;
          } else if (k < 0.50) {
            final u = Curves.easeOutCubic.transform((k - 0.18) / 0.32);
            scaleX = lerpDouble(1.28, 0.90, u)!;
            scaleY = lerpDouble(0.70, 1.15, u)!;
            dy = -10.0 * sin(u * pi);
            rotation = 0.06 * sin(u * pi);
          } else {
            final u = Curves.easeOutCubic.transform((k - 0.50) / 0.50);
            scaleX = lerpDouble(0.90, 1.0, u)!;
            scaleY = lerpDouble(1.15, 1.0, u)!;
            dy = 0.0;
            rotation = 0.0;
          }

          glow = sin(k * pi) * 0.62;
          sparks = k;
          idleMix = k;
        }

        final idleWave = sin(idlePhase);
        final idleSway = sin(idlePhase + 0.8);
        scaleY *= 1.0 + 0.042 * idleWave * idleMix;
        scaleX *= 1.0 - 0.022 * idleWave * idleMix;
        rotation += 0.038 * idleSway * idleMix;
        final ambientGlow = (0.18 + 0.08 * idleWave) * idleMix;
        final totalGlow = (glow + ambientGlow).clamp(0.0, 0.72);

        return SizedBox(
          width: 90,
          height: 80,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              if (totalGlow > 0.01)
                OverflowBox(
                  maxWidth: 160,
                  maxHeight: 160,
                  child: Container(
                    width: 146,
                    height: 146,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFFFFB732)
                              .withValues(alpha: totalGlow * 0.55),
                          const Color(0xFFFF8400)
                              .withValues(alpha: totalGlow * 0.45),
                          const Color(0xFFFF8400).withValues(alpha: 0.0),
                        ],
                        stops: const [0.0, 0.42, 1.0],
                      ),
                    ),
                  ),
                ),
              if (sparks > 0.0 && sparks < 1.0)
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _SparkBurstPainter(progress: sparks),
                    ),
                  ),
                ),
              Opacity(
                opacity: opacity,
                child: Transform.translate(
                  offset: Offset(0, dy),
                  child: Transform(
                    alignment: Alignment.bottomCenter,
                    transform: Matrix4.identity()
                      ..rotateZ(rotation)
                      ..scale(scaleX, scaleY, 1.0),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      transitionBuilder: (child, animation) =>
                          FadeTransition(opacity: animation, child: child),
                      child: Text(
                        emoji,
                        key: ValueKey<String>(emoji),
                        style: const TextStyle(
                          fontSize: 70,
                          height: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStreakText() {
    return AnimatedBuilder(
      animation: _countController,
      builder: (context, _) {
        final c = _countController.value;
        double numScale = 1.0;
        if (c > 0.0 && c < 1.0) {
          if (c < 0.42) {
            numScale = 1.0 + 0.22 * Curves.easeOutCubic.transform(c / 0.42);
          } else if (c < 0.72) {
            numScale = lerpDouble(
              1.22,
              0.96,
              Curves.easeInOut.transform((c - 0.42) / 0.30),
            )!;
          } else {
            numScale = lerpDouble(
              0.96,
              1.0,
              Curves.easeOut.transform((c - 0.72) / 0.28),
            )!;
          }
        }
        final colorFlash = c > 0.0 && c < 1.0 ? sin(c * pi) : 0.0;
        final streakColor = Color.lerp(
          const Color(0xFFFF8400),
          const Color(0xFFFFC54D),
          colorFlash * 0.75,
        )!;

        final dc = ((c - 0.14) / 0.72).clamp(0.0, 1.0);
        final daysBounce = c > 0.0 && c < 1.0 ? sin(dc * pi) : 0.0;
        final daysScale = 1.0 + daysBounce * 0.08;
        final daysDy = -daysBounce * 3.5;

        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Transform.scale(
              scale: numScale,
              child: _OdometerNumber(
                oldValue: widget.oldStreak,
                newValue: widget.newStreak,
                progress: c,
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.w900,
                  color: streakColor,
                  height: 1.0,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Flexible(
              child: Transform.translate(
                offset: Offset(0, daysDy),
                child: Transform.scale(
                  scale: daysScale,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    S.of(context).days,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 3,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF8400),
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPanel() {
    return AnimatedBuilder(
      animation: Listenable.merge([_landController, _countController]),
      builder: (context, child) {
        final lt = _landController.value;
        final ct = _countController.value;

        Offset recoilOffset = Offset.zero;
        double recoilScaleX = 1.0;
        double recoilScaleY = 1.0;
        double landGlow = 0.0;

        if (_landController.status != AnimationStatus.dismissed &&
            lt >= _impactAt) {
          final k = ((lt - _impactAt) / (1.0 - _impactAt)).clamp(0.0, 1.0);
          final wave = sin(k * pi * 2.2) * pow(1.0 - k, 1.6);
          recoilOffset = Offset(0, 8.0 * wave);
          recoilScaleY = 1.0 - 0.032 * wave;
          recoilScaleX = 1.0 + 0.022 * wave;
          landGlow = sin(k * pi) * (1.0 - k * 0.35);
        }

        final countGlow = ct > 0.0 && ct < 1.0 ? sin(ct * pi) * 0.85 : 0.0;
        final accentGlow = max(landGlow, countGlow).clamp(0.0, 1.0);
        final shimmerProgress =
            ct > 0.05 && ct < 0.95 ? (ct - 0.05) / 0.90 : 0.0;

        return _IslandPanel(
          animation: _panelController,
          useSpring: true,
          clipContent: false,
          recoilOffset: recoilOffset,
          recoilScaleX: recoilScaleX,
          recoilScaleY: recoilScaleY,
          shimmerProgress: shimmerProgress,
          accentGlow: accentGlow,
          child: child!,
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildEmoji(),
          if (widget.showStreakText) Flexible(child: _buildStreakText()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (!widget.enableScrim) {
      return Positioned(
        top: 0,
        left: 0,
        right: 0,
        child: Material(
          color: Colors.transparent,
          child: GestureDetector(
            onTap: widget.onTap,
            behavior: HitTestBehavior.opaque,
            child: _buildPanel(),
          ),
        ),
      );
    }

    return Positioned.fill(
      child: Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _scrimAnimation,
                builder: (context, _) {
                  final alpha =
                      _scrimAnimation.value * (isDark ? 0.50 : 0.34);
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: dismiss,
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: alpha),
                    ),
                  );
                },
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: GestureDetector(
                onTap: widget.onTap ?? dismiss,
                onVerticalDragUpdate: (details) {
                  final delta = details.primaryDelta;
                  if (delta != null && delta < -6) {
                    dismiss();
                  }
                },
                behavior: HitTestBehavior.opaque,
                child: _buildPanel(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OdometerNumber extends StatelessWidget {
  final int oldValue;
  final int newValue;
  final double progress;
  final TextStyle style;

  const _OdometerNumber({
    required this.oldValue,
    required this.newValue,
    required this.progress,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    final oldStr = oldValue.toString();
    final newStr = newValue.toString();
    final maxLen = max(oldStr.length, newStr.length);
    final direction = newValue >= oldValue ? 1.0 : -1.0;

    final oldChars = List<String>.generate(maxLen, (i) {
      final idx = i - (maxLen - oldStr.length);
      return idx >= 0 ? oldStr[idx] : '';
    });
    final newChars = List<String>.generate(maxLen, (i) {
      final idx = i - (maxLen - newStr.length);
      return idx >= 0 ? newStr[idx] : '';
    });

    final step = maxLen > 1 ? min(0.08, 0.30 / (maxLen - 1)) : 0.0;
    final window = 1.0 - step * (maxLen - 1);
    const double travel = 52.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(maxLen, (i) {
        final oldChar = oldChars[i];
        final newChar = newChars[i];

        if (oldChar == newChar) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(newChar, style: style),
          );
        }

        final slotFromRight = maxLen - 1 - i;
        final start = slotFromRight * step;
        final rawT = ((progress - start) / window).clamp(0.0, 1.0);

        final oldMove = Curves.easeInCubic.transform(rawT);
        final newMove = Curves.easeOutBack.transform(rawT);

        final oldDy = -direction * travel * oldMove;
        final newDy = direction * travel * (1.0 - newMove);
        final oldOpacity = (1.0 - rawT * 1.45).clamp(0.0, 1.0);
        final newOpacity = (rawT * 1.55).clamp(0.0, 1.0);

        double widthFactor = 1.0;
        if (oldChar.isEmpty) {
          widthFactor = Curves.easeOutCubic.transform(rawT);
        } else if (newChar.isEmpty) {
          widthFactor = 1.0 - Curves.easeInCubic.transform(rawT);
        }

        return ClipRect(
          child: Align(
            alignment: Alignment.center,
            widthFactor: widthFactor,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  if (newChar.isNotEmpty)
                    Opacity(
                      opacity: newOpacity,
                      child: Transform.translate(
                        offset: Offset(0, newDy),
                        child: Text(newChar, style: style),
                      ),
                    ),
                  if (oldChar.isNotEmpty)
                    Opacity(
                      opacity: oldOpacity,
                      child: Transform.translate(
                        offset: Offset(0, oldDy),
                        child: Text(oldChar, style: style),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _SparkBurstPainter extends CustomPainter {
  final double progress;

  _SparkBurstPainter({required this.progress});

  static const int _streakCount = 10;
  static const int _emberCount = 8;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.56);
    final ringFade = pow(1.0 - progress, 1.7).toDouble().clamp(0.0, 1.0);

    if (ringFade > 0.01) {
      final ringEase = Curves.easeOutCubic.transform(progress);
      final ringRadius = lerpDouble(18.0, 74.0, ringEase)!;
      final ringPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = lerpDouble(6.5, 0.5, ringEase)!
        ..color = const Color(0xFFFFA726).withValues(alpha: ringFade * 0.72);
      canvas.drawCircle(center, ringRadius, ringPaint);
    }

    final eased = Curves.easeOutCubic.transform(progress);
    const streakPalette = [
      Color(0xFFFF8400),
      Color(0xFFFFB732),
      Color(0xFFFFE082),
    ];

    final streakPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < _streakCount; i++) {
      final frac = i / (_streakCount - 1);
      final angle = -pi * 1.06 + (pi * 1.12) * frac;
      final speed = 44.0 + (i % 3) * 16.0;
      final tailLag = (1.0 - progress) * (13.0 + (i % 2) * 6.0);
      final gravity = 28.0 * progress * progress;

      final dist = speed * eased;
      final head = Offset(
        center.dx + cos(angle) * dist,
        center.dy + sin(angle) * dist + gravity,
      );
      final tailDist = max(0.0, dist - tailLag);
      final tail = Offset(
        center.dx + cos(angle) * tailDist,
        center.dy + sin(angle) * tailDist + gravity * 0.75,
      );

      final fade = (1.0 - pow(progress, 1.35)).toDouble().clamp(0.0, 1.0);
      streakPaint
        ..strokeWidth = lerpDouble(4.2, 1.0, progress)! - (i % 2) * 0.6
        ..color = streakPalette[i % streakPalette.length]
            .withValues(alpha: fade);
      canvas.drawLine(tail, head, streakPaint);
    }

    final emberPaint = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < _emberCount; i++) {
      final angle = -pi * 0.96 + (pi * 0.92) * (i / (_emberCount - 1));
      final speed = 58.0 + (i % 3) * 18.0;
      final emberP = ((progress - 0.05) / 0.95).clamp(0.0, 1.0);
      final ee = Curves.easeOutQuart.transform(emberP);
      final driftY = -10.0 * emberP + 20.0 * emberP * emberP;

      final pos = Offset(
        center.dx + cos(angle) * speed * ee,
        center.dy + sin(angle) * speed * ee + driftY,
      );

      final twinkle = 0.65 + 0.35 * sin(progress * pi * 5.0 + i * 1.9);
      final fade = (1.0 - emberP) * twinkle;
      if (fade <= 0.02) continue;

      emberPaint.color = (i.isEven
              ? const Color(0xFFFFF3C4)
              : const Color(0xFFFF9F1C))
          .withValues(alpha: fade.clamp(0.0, 1.0));

      if (i % 3 == 0) {
        _drawSparkStar(canvas, pos, (5.2 - (i % 2)) * (1.0 - emberP * 0.45),
            emberPaint);
      } else {
        canvas.drawCircle(
          pos,
          (2.8 - (i % 2) * 0.6) * (1.0 - emberP * 0.4),
          emberPaint,
        );
      }
    }
  }

  void _drawSparkStar(Canvas canvas, Offset c, double r, Paint paint) {
    final inner = r * 0.32;
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..lineTo(c.dx + inner, c.dy - inner)
      ..lineTo(c.dx + r, c.dy)
      ..lineTo(c.dx + inner, c.dy + inner)
      ..lineTo(c.dx, c.dy + r)
      ..lineTo(c.dx - inner, c.dy + inner)
      ..lineTo(c.dx - r, c.dy)
      ..lineTo(c.dx - inner, c.dy - inner)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SparkBurstPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class DropClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, 0);

    path.cubicTo(
      0,
      size.height * 0.85,
      size.width * 0.15,
      size.height,
      size.width * 0.5,
      size.height,
    );

    path.cubicTo(
      size.width * 0.85,
      size.height,
      size.width,
      size.height * 0.85,
      size.width,
      0,
    );

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class SubscriptionIsland {
  static void show(BuildContext context, {required VoidCallback onFinished}) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry; 

    overlayEntry = OverlayEntry(
      builder: (context) => SubscriptionIslandWidget(
        onDismissed: () {
          overlayEntry.remove();
          onFinished();
        },
      ),
    );

    overlay.insert(overlayEntry);
  }
}

class SubscriptionIslandWidget extends StatefulWidget {
  final VoidCallback onDismissed;

  const SubscriptionIslandWidget({super.key, required this.onDismissed});

  @override
  State<SubscriptionIslandWidget> createState() =>
      _SubscriptionIslandWidgetState();
}

class _SubscriptionIslandWidgetState extends State<SubscriptionIslandWidget>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _animController;

  late Animation<double> _panelAnimation;
  late Animation<double> _textMorphAnimation;
  late Animation<Offset> _plusFlyAnimation;
  late Animation<double> _plusScaleAnimation;

  bool _showParticles = false;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 450),
      reverseDuration: const Duration(milliseconds: 350),
      vsync: this,
    );

    _panelAnimation = CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    _animController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );

    _textMorphAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.2, 0.55, curve: Curves.easeInOutCubic),
      ),
    );

    _plusFlyAnimation = Tween<Offset>(
      begin: const Offset(1.2, -1.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.45, 0.75, curve: Curves.easeOutBack),
      ),
    );

    _plusScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.45, 0.70, curve: Curves.easeOutCubic),
      ),
    );

    _runSequence();
  }

  Future<void> _runSequence() async {
    await _slideController.forward();
    await Future.delayed(const Duration(milliseconds: 150));

    _animController.forward();

    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() {
        _showParticles = true;
      });
    }
  }

  Future<void> _dismiss() async {
    if (_isDismissing) return;
    _isDismissing = true;

    if (mounted) {
      setState(() {
        _showParticles = false;
      });
      await _slideController.reverse();
      widget.onDismissed();
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.white;

    final textStyle = TextStyle(
      fontFamily: 'Nunito',
      fontVariations: const [
        FontVariation('wdth', 115),
        FontVariation('wght', 750),
      ],
      fontSize: 48,
      color: textColor,
      fontWeight: FontWeight.bold,
      height: 1.0,
    );

    return Positioned.fill(
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => _dismiss(),
        child: Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: GestureDetector(
                  onVerticalDragUpdate: (details) {
                    final delta = details.primaryDelta;
                    if (delta != null && delta < -5) {
                      _dismiss();
                    }
                  },
                  child: _IslandPanel(
                    animation: _panelAnimation,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned.fill(
                          child: PlusParticlesWidget(
                            isAnimating: _showParticles,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: AnimatedBuilder(
                            animation: _animController,
                            builder: (context, child) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('w', style: textStyle),
                                  ClipRect(
                                    child: SizeTransition(
                                      axis: Axis.horizontal,
                                      sizeFactor: _textMorphAnimation,
                                      child: FadeTransition(
                                        opacity: _textMorphAnimation,
                                        child: Text('ave', style: textStyle),
                                      ),
                                    ),
                                  ),
                                  SizeTransition(
                                    axis: Axis.horizontal,
                                    sizeFactor: _plusScaleAnimation,
                                    child: Transform.translate(
                                      offset: const Offset(0, -5),
                                      child: SlideTransition(
                                        position: _plusFlyAnimation,
                                        child: ScaleTransition(
                                          scale: _plusScaleAnimation,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              left: 1.0,
                                            ),
                                            child: Text(
                                              '+',
                                              style: textStyle.copyWith(
                                                fontSize: 30,
                                                color: const Color.fromARGB(
                                                  255,
                                                  0,
                                                  110,
                                                  200,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PlusParticle {
  double x;
  double y;
  double size;
  double speedY;
  double speedX;
  double opacity;
  double maxOpacity;

  PlusParticle({
    required this.x,
    required this.y,
    required this.size,
    required this.speedY,
    required this.speedX,
    required this.opacity,
    required this.maxOpacity,
  });
}

class PlusParticlesWidget extends StatefulWidget {
  final bool isAnimating;
  const PlusParticlesWidget({super.key, required this.isAnimating});

  @override
  State<PlusParticlesWidget> createState() => _PlusParticlesWidgetState();
}

class _PlusParticlesWidgetState extends State<PlusParticlesWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<PlusParticle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..addListener(_updateParticles);

    if (widget.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(PlusParticlesWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isAnimating && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.isAnimating && _controller.isAnimating) {
      _controller.stop();
    }
  }

  void _updateParticles() {
    if (!mounted) return;
    setState(() {
      if (widget.isAnimating &&
          _particles.length < 25 &&
          _random.nextDouble() < 0.3) {
        _particles.add(
          PlusParticle(
            x: _random.nextDouble() * 120 - 60,
            y: 0,
            size: _random.nextDouble() * 12 + 10,
            speedY: _random.nextDouble() * 1.5 + 1.0,
            speedX: (_random.nextDouble() - 0.5) * 0.8,
            opacity: 1.0,
            maxOpacity: _random.nextDouble() * 0.5 + 0.5,
          ),
        );
      }

      for (int i = _particles.length - 1; i >= 0; i--) {
        final p = _particles[i];
        p.y -= p.speedY;
        p.x += p.speedX;
        p.opacity -= 0.015;

        if (p.opacity <= 0) {
          _particles.removeAt(i);
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ParticlesPainter(_particles),
    );
  }
}

class _ParticlesPainter extends CustomPainter {
  final List<PlusParticle> particles;

  _ParticlesPainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: '+',
          style: TextStyle(
            fontFamily: 'Nunito',
            fontSize: p.size,
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 0, 110, 200)
                .withOpacity(p.opacity.clamp(0.0, 1.0)),
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(size.width / 2 + p.x, size.height / 2 + p.y),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlesPainter oldDelegate) => true;
}

// this code was written by WAVES