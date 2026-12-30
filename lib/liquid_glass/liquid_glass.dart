import 'dart:ui' show FontFeature, ImageFilter, lerpDouble;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

class LiquidGlassItem {
  final String offIcon;
  final String onIcon;
  final String label;

  const LiquidGlassItem({
    required this.offIcon,
    required this.onIcon,
    required this.label,
  });
}

class LiquidGlassPanel extends StatelessWidget {
  final Widget? child;
  final double radius;
  final double blurSigma;
  final double tintOpacity;
  final double edgeStrength;
  final bool shadow;
  final EdgeInsetsGeometry padding;

  const LiquidGlassPanel({
    super.key,
    this.child,
    this.radius = 28,
    this.blurSigma = 0,
    this.tintOpacity = 0.42,
    this.edgeStrength = 1.0,
    this.shadow = true,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    Widget glass = CustomPaint(
      painter: _PanelBodyPainter(
        base: theme.cardColor,
        tint: tintOpacity,
        isDark: isDark,
        radius: radius,
      ),
      foregroundPainter: _PanelEdgePainter(
        isDark: isDark,
        radius: radius,
        strength: edgeStrength,
      ),
      child: Padding(
        padding: padding,
        child: child ?? const SizedBox.expand(),
      ),
    );

    if (blurSigma > 0 && !kIsWeb) {
      glass = BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: glass,
      );
    }

    return Stack(
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: [
        if (shadow)
          Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _ShadowPainter(
                  radius: radius,
                  blur: 26,
                  dy: 9,
                  color: Colors.black.withValues(alpha: isDark ? 0.40 : 0.12),
                ),
              ),
            ),
          ),
        ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: glass,
        ),
      ],
    );
  }
}

class LiquidGlassSelectionPill extends StatelessWidget {
  final double pressProgress;
  final double stretchX;
  final double stretchY;

  const LiquidGlassSelectionPill({
    super.key,
    this.pressProgress = 0.0,
    this.stretchX = 1.0,
    this.stretchY = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.diagonal3Values(stretchX, stretchY, 1),
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _PillPainter(isDark: isDark, press: pressProgress),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class LiquidGlassNavBar extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<LiquidGlassItem> items;
  final GlobalKey? panelKey;
  final double contentOpacity;
  final double expandProgress;
  final bool animateSelection;

  const LiquidGlassNavBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.items,
    this.panelKey,
    this.contentOpacity = 1.0,
    this.expandProgress = 0.0,
    this.animateSelection = true,
  });

  @override
  State<LiquidGlassNavBar> createState() => _LiquidGlassNavBarState();
}

class _LiquidGlassNavBarState extends State<LiquidGlassNavBar>
    with TickerProviderStateMixin {
  static const SpringDescription _spring =
      SpringDescription(mass: 1, stiffness: 280, damping: 22);

  late final AnimationController _move;
  late final AnimationController _press;

  double _pos = 0;
  int _target = 0;
  bool _dragging = false;
  double _grabOffset = 0;
  int _hapticIndex = 0;

  double _lastPos = 0;
  int _lastMicros = 0;
  double _vel = 0; 

  @override
  void initState() {
    super.initState();
    _pos = widget.selectedIndex.toDouble();
    _lastPos = _pos;
    _target = widget.selectedIndex;
    _hapticIndex = widget.selectedIndex;

    _move = AnimationController.unbounded(vsync: this, value: _pos);
    _move.addListener(_onMoveTick);

    _press = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
      reverseDuration: const Duration(milliseconds: 260),
    );
  }

  void _onMoveTick() {
    if (_dragging) return;
    final double maxPos = widget.items.length - 1 + 0.08;
    final next = _move.value.clamp(-0.08, maxPos).toDouble();
    _sampleVelocity(next);
    _pos = next;
  }

  void _sampleVelocity(double next) {
    final now = DateTime.now().microsecondsSinceEpoch;
    final dt = (now - _lastMicros) / 1e6;
    if (_lastMicros != 0 && dt > 0.0005 && dt < 0.08) {
      final raw = (next - _lastPos) / dt;
      _vel = _vel * 0.55 + raw * 0.45;
    }
    _lastPos = next;
    _lastMicros = now;
  }

  @override
  void didUpdateWidget(covariant LiquidGlassNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_dragging) return;
    if (widget.selectedIndex != _target) {
      if (widget.animateSelection && widget.contentOpacity >= 1.0) {
        _animateTo(widget.selectedIndex);
      } else {
        _jumpTo(widget.selectedIndex);
      }
    }
  }

  @override
  void dispose() {
    _move.dispose();
    _press.dispose();
    super.dispose();
  }

  void _animateTo(int index, {double velocity = 0}) {
    _target = index;
    _move.animateWith(
      SpringSimulation(_spring, _pos, index.toDouble(), velocity),
    );
  }

  void _jumpTo(int index) {
    _move.stop();
    _target = index;
    _vel = 0;
    _lastMicros = 0;
    _pos = index.toDouble();
    _lastPos = _pos;
    _move.value = _pos;
  }

  double _posFromDx(double dx, double insetH, double itemWidth) {
    return (dx - insetH) / itemWidth - 0.5;
  }

  bool _isOnPill(double dx, double insetH, double itemWidth) {
    final double f = _posFromDx(dx, insetH, itemWidth);
    return (f - _pos).abs() <= 0.5;
  }

  void _onTapDown(
    TapDownDetails d,
    double insetH,
    double itemWidth,
    double opacity,
  ) {
    if (opacity < 0.95) return;
    if (_isOnPill(d.localPosition.dx, insetH, itemWidth)) {
      _press.forward();
    }
  }

  void _onTapUp(
    TapUpDetails d,
    double insetH,
    double itemWidth,
    double opacity,
  ) {
    _press.reverse();
    if (opacity < 0.95) return;
    final int index = ((d.localPosition.dx - insetH) / itemWidth)
        .floor()
        .clamp(0, widget.items.length - 1);
    HapticFeedback.lightImpact();
    _animateTo(index);
    widget.onDestinationSelected(index);
  }

  void _onTapCancel() {
    if (!_dragging) _press.reverse();
  }

  void _onDragStart(
    DragStartDetails d,
    double insetH,
    double itemWidth,
    double opacity,
  ) {
    if (opacity < 0.95) return;
    _dragging = true;
    _move.stop();
    final double f = _posFromDx(d.localPosition.dx, insetH, itemWidth);
    _grabOffset = (f - _pos).abs() <= 0.55 ? f - _pos : 0.0;
    _hapticIndex = _pos.round();
    _vel = 0;
    _press.forward();
  }

  void _onDragUpdate(DragUpdateDetails d, double insetH, double itemWidth) {
    if (!_dragging) return;
    final double f =
        _posFromDx(d.localPosition.dx, insetH, itemWidth) - _grabOffset;
    final double maxPos = (widget.items.length - 1).toDouble();
    final next = f.clamp(0.0, maxPos).toDouble();
    _sampleVelocity(next);
    _pos = next;
    _move.value = next;

    final int idx = _pos.round();
    if (idx != _hapticIndex) {
      _hapticIndex = idx;
      HapticFeedback.selectionClick();
    }
  }

  void _onDragEnd(double velocityPx, double itemWidth) {
    if (!_dragging) return;
    _dragging = false;
    _press.reverse();

    final double v = velocityPx / itemWidth;
    _vel = v;
    final int target =
        (_pos + v * 0.14).round().clamp(0, widget.items.length - 1);

    _animateTo(target, velocity: v);
    if (target != widget.selectedIndex) {
      HapticFeedback.lightImpact();
      widget.onDestinationSelected(target);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final Color textColor = isDark ? Colors.white : const Color(0xFF1C1C1E);
    final double panelHeight = lerpDouble(68, 104, widget.expandProgress)!;
    final double safeOpacity = widget.contentOpacity.clamp(0.0, 1.0);
    final int count = widget.items.length;

    const double barInsetH = 8;
    const double tabZoneH = 68;

    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        bottom: true,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
          child: SizedBox(
            key: widget.panelKey,
            height: panelHeight,
            child: LiquidGlassPanel(
              radius: 34,
              blurSigma: 0, 
              tintOpacity: isDark ? 0.50 : 0.55,
              edgeStrength: 1.1,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: tabZoneH,
                    child: Opacity(
                      opacity: safeOpacity,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final double totalWidth = constraints.maxWidth;
                          final double usable = totalWidth - barInsetH * 2;
                          final double itemWidth = usable / count;

                          return GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTapDown: (d) => _onTapDown(
                              d,
                              barInsetH,
                              itemWidth,
                              safeOpacity,
                            ),
                            onTapUp: (d) => _onTapUp(
                              d,
                              barInsetH,
                              itemWidth,
                              safeOpacity,
                            ),
                            onTapCancel: _onTapCancel,
                            onHorizontalDragStart: (d) => _onDragStart(
                              d,
                              barInsetH,
                              itemWidth,
                              safeOpacity,
                            ),
                            onHorizontalDragUpdate: (d) =>
                                _onDragUpdate(d, barInsetH, itemWidth),
                            onHorizontalDragEnd: (d) => _onDragEnd(
                                d.primaryVelocity ?? 0, itemWidth),
                            onHorizontalDragCancel: () =>
                                _onDragEnd(0, itemWidth),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Positioned(
                                  left: barInsetH,
                                  right: barInsetH,
                                  top: 0,
                                  bottom: 0,
                                  child: IgnorePointer(
                                    child: AnimatedBuilder(
                                      animation: _move,
                                      builder: (context, _) {
                                        return _TabsRow(
                                          items: widget.items,
                                          textColor: textColor,
                                          position: _pos,
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabsRow extends StatelessWidget {
  final List<LiquidGlassItem> items;
  final Color textColor;
  final double position;

  const _TabsRow({
    required this.items,
    required this.textColor,
    required this.position,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < items.length; i++)
          Expanded(
            child: _TabItem(
              item: items[i],
              textColor: textColor,
              closeness: (1.0 - (position - i).abs()).clamp(0.0, 1.0),
            ),
          ),
      ],
    );
  }
}

class _TabItem extends StatelessWidget {
  final LiquidGlassItem item;
  final Color textColor;
  final double closeness;

  const _TabItem({
    required this.item,
    required this.textColor,
    required this.closeness,
  });

  @override
  Widget build(BuildContext context) {
    final t = Curves.easeOutCubic.transform(closeness);
    final muted = Theme.of(context).brightness == Brightness.dark ? 0.48 : 0.58;
    final labelOpacity = lerpDouble(muted, 1.0, t)!;
    final scale = lerpDouble(1.0, 1.06, t)!;
    final offOpacity = (1.0 - t) * muted;
    final onOpacity = t;
    final cachePx =
        (24 * MediaQuery.devicePixelRatioOf(context)).round().clamp(48, 192);

    return Transform.scale(
      scale: scale,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (offOpacity > 0.01)
                  Opacity(
                    opacity: offOpacity,
                    child: Image.asset(
                      item.offIcon,
                      width: 24,
                      height: 24,
                      cacheWidth: cachePx,
                      cacheHeight: cachePx,
                      filterQuality: FilterQuality.medium,
                      isAntiAlias: true,
                      gaplessPlayback: true,
                    ),
                  ),
                if (onOpacity > 0.01)
                  Opacity(
                    opacity: onOpacity,
                    child: Image.asset(
                      item.onIcon,
                      width: 24,
                      height: 24,
                      cacheWidth: cachePx,
                      cacheHeight: cachePx,
                      filterQuality: FilterQuality.medium,
                      isAntiAlias: true,
                      gaplessPlayback: true,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              height: 1.0,
              fontFeatures: const [FontFeature.tabularFigures()],
              color: textColor.withValues(alpha: labelOpacity),
            ),
          ),
        ],
      ),
    );
  }
}

void _paintEdgeGlow(
  Canvas canvas,
  RRect rrect,
  Rect rect, {
  required double alpha,
  required int passes,
  required double step,
  required double width,
}) {
  for (int i = 0; i < passes; i++) {
    final double f = 1.0 - i / passes;
    final double a = (alpha * f * f).clamp(0.0, 1.0).toDouble();
    canvas.drawRRect(
      rrect.deflate(1.0 + i * step),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: a),
            Colors.white.withValues(alpha: a * 0.22),
            Colors.white.withValues(alpha: a * 0.18),
            Colors.white.withValues(alpha: a * 0.85),
          ],
          stops: const [0.0, 0.32, 0.68, 1.0],
        ).createShader(rect),
    );
  }
}

void _paintRim(
  Canvas canvas,
  RRect rrect,
  Rect rect, {
  required double strength,
  required double hairline,
}) {
  if (hairline > 0) {
    canvas.drawRRect(
      rrect.deflate(0.25),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.5
        ..color = Colors.black.withValues(alpha: hairline),
    );
  }
  canvas.drawRRect(
    rrect.deflate(0.8),
    Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.15
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withValues(alpha: (0.95 * strength).clamp(0.0, 1.0)),
          Colors.white.withValues(alpha: (0.32 * strength).clamp(0.0, 1.0)),
          Colors.white.withValues(alpha: (0.08 * strength).clamp(0.0, 1.0)),
          Colors.white.withValues(alpha: (0.50 * strength).clamp(0.0, 1.0)),
        ],
        stops: const [0.0, 0.22, 0.72, 1.0],
      ).createShader(rect),
  );
}

class _ShadowPainter extends CustomPainter {
  final double radius;
  final double blur;
  final double dy;
  final Color color;

  const _ShadowPainter({
    required this.radius,
    required this.blur,
    required this.dy,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final RRect rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    final double bleed = blur * 1.5 + dy.abs() + 4;

    final Path outside = Path.combine(
      PathOperation.difference,
      Path()..addRect(rect.inflate(bleed)),
      Path()..addRRect(rrect),
    );

    canvas.save();
    canvas.clipPath(outside);
    canvas.drawRRect(
      rrect.shift(Offset(0, dy)),
      Paint()
        ..color = color
        ..maskFilter = kIsWeb
            ? null
            : MaskFilter.blur(BlurStyle.normal, blur / 2),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ShadowPainter old) {
    return old.radius != radius ||
        old.blur != blur ||
        old.dy != dy ||
        old.color != color;
  }
}

class _PanelBodyPainter extends CustomPainter {
  final Color base;
  final double tint;
  final bool isDark;
  final double radius;

  const _PanelBodyPainter({
    required this.base,
    required this.tint,
    required this.isDark,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final RRect rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    canvas.drawRRect(
      rrect,
      Paint()
        ..color = (isDark ? const Color(0xFF2A2A2C) : const Color(0xFFF4F4F6))
            .withValues(alpha: isDark ? 0.92 : 0.94),
    );
    canvas.drawRRect(
      rrect,
      Paint()..color = base.withValues(alpha: tint * 0.35),
    );

    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: isDark ? 0.16 : 0.55),
            Colors.white.withValues(alpha: isDark ? 0.04 : 0.18),
            Colors.white.withValues(alpha: 0.0),
            Colors.black.withValues(alpha: isDark ? 0.14 : 0.04),
          ],
          stops: const [0.0, 0.28, 0.62, 1.0],
        ).createShader(rect),
    );

    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: isDark ? 0.12 : 0.28),
            Colors.white.withValues(alpha: 0.0),
            Colors.white.withValues(alpha: isDark ? 0.04 : 0.10),
          ],
          stops: const [0.0, 0.45, 1.0],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant _PanelBodyPainter old) {
    return old.base != base ||
        old.tint != tint ||
        old.isDark != isDark ||
        old.radius != radius;
  }
}

class _PanelEdgePainter extends CustomPainter {
  final bool isDark;
  final double radius;
  final double strength;

  const _PanelEdgePainter({
    required this.isDark,
    required this.radius,
    required this.strength,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final RRect rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    _paintEdgeGlow(
      canvas,
      rrect,
      rect,
      alpha: (isDark ? 0.24 : 0.55) * strength,
      passes: kIsWeb ? 2 : 5,
      step: 1.6,
      width: 2.2,
    );
    _paintRim(
      canvas,
      rrect,
      rect,
      strength: (isDark ? 0.65 : 1.0) * strength,
      hairline: isDark ? 0.35 : 0.06,
    );
  }

  @override
  bool shouldRepaint(covariant _PanelEdgePainter old) {
    return old.isDark != isDark ||
        old.radius != radius ||
        old.strength != strength;
  }
}

class _PillPainter extends CustomPainter {
  final bool isDark;
  final double press;

  const _PillPainter({required this.isDark, required this.press});

  @override
  void paint(Canvas canvas, Size size) {
  }

  @override
  bool shouldRepaint(covariant _PillPainter old) {
    return old.isDark != isDark || old.press != press;
  }
}

// this code was written by WAVES
