import 'dart:ui';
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
    this.blurSigma = 8,
    this.tintOpacity = 0.34,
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

    if (blurSigma > 0) {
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
                  blur: 20,
                  dy: 6,
                  color: Colors.black.withOpacity(isDark ? 0.30 : 0.08),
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

  const LiquidGlassSelectionPill({super.key, this.pressProgress = 0.0});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RepaintBoundary(
      child: CustomPaint(
        painter: _PillPainter(isDark: isDark, press: pressProgress),
        child: const SizedBox.expand(),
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
      SpringDescription(mass: 1, stiffness: 300, damping: 28);

  late final AnimationController _move;
  late final AnimationController _press;

  double _pos = 0;
  int _target = 0;
  bool _dragging = false;
  double _grabOffset = 0;
  int _hapticIndex = 0;

  @override
  void initState() {
    super.initState();
    _pos = widget.selectedIndex.toDouble();
    _target = widget.selectedIndex;
    _hapticIndex = widget.selectedIndex;

    _move = AnimationController.unbounded(vsync: this, value: _pos);
    _move.addListener(() {
      if (_dragging) return;
      final double maxPos = widget.items.length - 1 + 0.08;
      setState(() => _pos = _move.value.clamp(-0.08, maxPos).toDouble());
    });

    _press = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      reverseDuration: const Duration(milliseconds: 280),
    );
    _press.addListener(() => setState(() {}));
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
    setState(() => _pos = index.toDouble());
  }

  bool _isOnPill(double dx, double itemWidth) {
    final double f = dx / itemWidth - 0.5;
    return (f - _pos).abs() <= 0.5;
  }

  void _onTapDown(TapDownDetails d, double itemWidth, double opacity) {
    if (opacity < 0.95) return;
    if (_isOnPill(d.localPosition.dx, itemWidth)) {
      _press.forward();
    }
  }

  void _onTapUp(TapUpDetails d, double itemWidth, double opacity) {
    _press.reverse();
    if (opacity < 0.95) return;
    final int index = (d.localPosition.dx / itemWidth)
        .floor()
        .clamp(0, widget.items.length - 1);
    HapticFeedback.lightImpact();
    _animateTo(index);
    widget.onDestinationSelected(index);
  }

  void _onTapCancel() {
    if (!_dragging) _press.reverse();
  }

  void _onDragStart(DragStartDetails d, double itemWidth, double opacity) {
    if (opacity < 0.95) return;
    _dragging = true;
    _move.stop();
    final double f = d.localPosition.dx / itemWidth - 0.5;
    _grabOffset = (f - _pos).abs() <= 0.5 ? f - _pos : 0.0;
    _hapticIndex = _pos.round();
    _press.forward();
  }

  void _onDragUpdate(DragUpdateDetails d, double itemWidth) {
    if (!_dragging) return;
    final double f = d.localPosition.dx / itemWidth - 0.5 - _grabOffset;
    final double maxPos = (widget.items.length - 1).toDouble();
    setState(() => _pos = f.clamp(0.0, maxPos).toDouble());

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
    final int target =
        (_pos + v * 0.12).round().clamp(0, widget.items.length - 1);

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
    final double inactiveOpacity = isDark ? 0.50 : 0.62;
    final double panelHeight = lerpDouble(68, 104, widget.expandProgress)!;
    final double safeOpacity = widget.contentOpacity.clamp(0.0, 1.0);
    final double press = Curves.easeOut.transform(_press.value);
    final int count = widget.items.length;
    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        bottom: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: SizedBox(
            key: widget.panelKey,
            height: panelHeight,
            child: LiquidGlassPanel(
              radius: 34,
              blurSigma: kIsWeb ? 0 : 8,
              tintOpacity: isDark ? 0.30 : 0.34,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 68,
                    child: Opacity(
                      opacity: safeOpacity,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final double totalWidth = constraints.maxWidth;
                          final double itemWidth = totalWidth / count;
                          final double pillW = itemWidth - 10;
                          final double pillLeft = _pos * itemWidth + 5;
                          final double pillScale = 1.0 + 0.10 * press;
                          final double lensScale = 1.06 + 0.10 * press;
                          final Rect hole = Rect.fromCenter(
                            center: Offset(pillLeft + pillW / 2, 34),
                            width: pillW * pillScale,
                            height: 58 * pillScale,
                          );

                          Widget pillBox(Widget child) {
                            return Positioned(
                              left: pillLeft,
                              top: 5,
                              width: pillW,
                              height: 58,
                              child: IgnorePointer(
                                child: Transform.scale(
                                  scale: pillScale,
                                  child: child,
                                ),
                              ),
                            );
                          }

                          return GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTapDown: (d) =>
                                _onTapDown(d, itemWidth, safeOpacity),
                            onTapUp: (d) =>
                                _onTapUp(d, itemWidth, safeOpacity),
                            onTapCancel: _onTapCancel,
                            onHorizontalDragStart: (d) =>
                                _onDragStart(d, itemWidth, safeOpacity),
                            onHorizontalDragUpdate: (d) =>
                                _onDragUpdate(d, itemWidth),
                            onHorizontalDragEnd: (d) => _onDragEnd(
                                d.primaryVelocity ?? 0, itemWidth),
                            onHorizontalDragCancel: () =>
                                _onDragEnd(0, itemWidth),
                            child: Stack(
                              clipBehavior: Clip.hardEdge,
                              children: [
                                if (press > 0.01)
                                  pillBox(
                                    CustomPaint(
                                      painter: _ShadowPainter(
                                        radius: 29,
                                        blur: 14,
                                        dy: 4,
                                        color: Colors.black.withOpacity(
                                          (isDark ? 0.50 : 0.20) * press,
                                        ),
                                      ),
                                    ),
                                  ),
                                Positioned.fill(
                                  child: IgnorePointer(
                                    child: ClipPath(
                                      clipper: _OutsidePillClipper(
                                        pill: hole.inflate(2),
                                        radius: 29 * pillScale + 2,
                                      ),
                                      child: _TabsRow(
                                        items: widget.items,
                                        textColor: textColor,
                                        opacity: inactiveOpacity,
                                        hideIndex: _pos.round().clamp(
                                          0,
                                          count - 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                pillBox(
                                  Stack(
                                    clipBehavior: Clip.hardEdge,
                                    children: [
                                      Positioned.fill(
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(29),
                                          child: Transform.scale(
                                            scale: lensScale,
                                            child: Stack(
                                              clipBehavior: Clip.hardEdge,
                                              children: [
                                                Positioned(
                                                  left: -pillLeft,
                                                  top: -5,
                                                  width: totalWidth,
                                                  height: 68,
                                                  child: _TabsRow(
                                                    items: widget.items,
                                                    activeIndex: _pos
                                                        .round()
                                                        .clamp(0, count - 1),
                                                    textColor: textColor,
                                                    opacity: 1.0,
                                                    onlyIndex: _pos
                                                        .round()
                                                        .clamp(0, count - 1),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned.fill(
                                        child: LiquidGlassSelectionPill(
                                          pressProgress: press,
                                        ),
                                      ),
                                    ],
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
  final double opacity;
  final int? activeIndex;
  final int? hideIndex;
  final int? onlyIndex;

  const _TabsRow({
    required this.items,
    required this.textColor,
    required this.opacity,
    this.activeIndex,
    this.hideIndex,
    this.onlyIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < items.length; i++)
          Expanded(
            child: _isHidden(i)
                ? const SizedBox.shrink()
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  Image.asset(
                    (activeIndex != null && i == activeIndex)
                        ? items[i].onIcon
                        : items[i].offIcon,
                    width: 24,
                    height: 24,
                    opacity: AlwaysStoppedAnimation<double>(
                      (activeIndex != null && i == activeIndex)
                          ? 1.0
                          : opacity,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    items[i].label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      height: 1.0,
                      color: textColor.withOpacity(
                        (activeIndex != null && i == activeIndex)
                            ? 1.0
                            : opacity,
                      ),
                    ),
                  ),
                    ],
                  ),
          ),
      ],
    );
  }

  bool _isHidden(int index) {
    if (hideIndex != null && index == hideIndex) return true;
    if (onlyIndex != null && index != onlyIndex) return true;
    return false;
  }
}

class _OutsidePillClipper extends CustomClipper<Path> {
  final Rect pill;
  final double radius;

  const _OutsidePillClipper({required this.pill, required this.radius});

  @override
  Path getClip(Size size) {
    final Path all = Path()
      ..addRect(Rect.fromLTWH(-20, -20, size.width + 40, size.height + 40));
    final Path hole = Path()
      ..addRRect(RRect.fromRectAndRadius(pill, Radius.circular(radius)));
    return Path.combine(PathOperation.difference, all, hole);
  }

  @override
  bool shouldReclip(covariant _OutsidePillClipper old) {
    return old.pill != pill || old.radius != radius;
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
            Colors.white.withOpacity(a),
            Colors.white.withOpacity(a * 0.25),
            Colors.white.withOpacity(a * 0.25),
            Colors.white.withOpacity(a * 0.85),
          ],
          stops: const [0.0, 0.35, 0.65, 1.0],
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
        ..color = Colors.black.withOpacity(hairline),
    );
  }
  canvas.drawRRect(
    rrect.deflate(1.0),
    Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withOpacity((0.95 * strength).clamp(0.0, 1.0)),
          Colors.white.withOpacity((0.10 * strength).clamp(0.0, 1.0)),
          Colors.white.withOpacity((0.10 * strength).clamp(0.0, 1.0)),
          Colors.white.withOpacity((0.75 * strength).clamp(0.0, 1.0)),
        ],
        stops: const [0.0, 0.35, 0.65, 1.0],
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
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur / 2),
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

    canvas.drawRRect(rrect, Paint()..color = base.withOpacity(tint));

    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withOpacity(isDark ? 0.06 : 0.30),
            Colors.white.withOpacity(0.0),
            Colors.black.withOpacity(isDark ? 0.10 : 0.035),
          ],
          stops: const [0.0, 0.55, 1.0],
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
      alpha: (isDark ? 0.18 : 0.55) * strength,
      passes: 5,
      step: 1.8,
      width: 2.2,
    );
    _paintRim(
      canvas,
      rrect,
      rect,
      strength: (isDark ? 0.55 : 1.0) * strength,
      hairline: isDark ? 0.35 : 0.08,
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
    final Rect rect = Offset.zero & size;
    final RRect rrect =
        RRect.fromRectAndRadius(rect, Radius.circular(size.height / 2));
    final double p = press;

    final Color body = isDark
        ? Colors.white.withOpacity(0.14 * (1.0 - 0.5 * p))
        : const Color(0xFF787880).withOpacity(0.20 * (1.0 - 0.55 * p));
    canvas.drawRRect(rrect, Paint()..color = body);

    if (p > 0.01) {
      canvas.drawRRect(
        rrect,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withOpacity((isDark ? 0.16 : 0.40) * p),
              Colors.white.withOpacity((isDark ? 0.04 : 0.10) * p),
            ],
          ).createShader(rect),
      );
    }

    _paintEdgeGlow(
      canvas,
      rrect,
      rect,
      alpha: (isDark ? 0.18 : 0.45) * p,
      passes: 4,
      step: 1.6,
      width: 2.0,
    );
    _paintRim(
      canvas,
      rrect,
      rect,
      strength: (isDark ? 0.55 : 0.90) * (0.12 + 0.88 * p),
      hairline: 0,
    );
  }

  @override
  bool shouldRepaint(covariant _PillPainter old) {
    return old.isDark != isDark || old.press != press;
  }
}

// this code was written by WAVES