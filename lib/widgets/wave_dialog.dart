import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WaveDialog extends StatelessWidget {
  const WaveDialog({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(22, 26, 22, 18),
    this.maxWidth = 360,
  });

  final Widget child;
  final EdgeInsets padding;
  final double maxWidth;

  static const double _radius = 34;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Stack(
          fit: StackFit.passthrough,
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _GlassShadowPainter(
                    radius: _radius,
                    blur: 34,
                    dy: 12,
                    color: Colors.black.withOpacity(isDark ? 0.45 : 0.18),
                  ),
                ),
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(_radius),
              child: CustomPaint(
                painter: _GlassBodyPainter(
                  base: theme.cardColor,
                  tint: isDark ? 0.72 : 0.88,
                  isDark: isDark,
                  radius: _radius,
                ),
                foregroundPainter: _GlassEdgePainter(
                  isDark: isDark,
                  radius: _radius,
                ),
                child: Padding(
                  padding: padding,
                  child: child,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WaveDialogButton extends StatefulWidget {
  const WaveDialogButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
    this.filled = false,
    this.height = 50,
    this.child,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color? color;
  final bool filled;
  final double height;
  final Widget? child;

  @override
  State<WaveDialogButton> createState() => _WaveDialogButtonState();
}

class _WaveDialogButtonState extends State<WaveDialogButton> {
  bool _down = false;

  bool get _enabled => widget.onPressed != null;

  void _setDown(bool value) {
    if (_down != value) setState(() => _down = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final Color accent = widget.color ?? theme.colorScheme.primary;
    final bool accentIsLight = accent.computeLuminance() > 0.55;
    final Color onAccent = accentIsLight ? Colors.black : Colors.white;
    final Color top =
        accentIsLight ? accent : Color.lerp(accent, Colors.white, 0.16)!;
    final Color bottom =
        accentIsLight ? Color.lerp(accent, Colors.black, 0.10)! : accent;
    final BorderRadius radius = BorderRadius.circular(widget.height / 2);

    final BoxDecoration decoration = widget.filled
        ? BoxDecoration(
            borderRadius: radius,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [top, bottom],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(accentIsLight ? 0.0 : 0.18),
            ),
            boxShadow: _enabled
                ? [
                    BoxShadow(
                      color: accentIsLight
                          ? Colors.black.withOpacity(0.35)
                          : accent.withOpacity(0.38),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : const [],
          )
        : BoxDecoration(
            borderRadius: radius,
            color: isDark
                ? Colors.white.withOpacity(0.14)
                : const Color(0xFF787880).withOpacity(0.16),
            border: Border.all(
              color: Colors.white.withOpacity(isDark ? 0.10 : 0.45),
            ),
            boxShadow: _enabled
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(isDark ? 0.30 : 0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : const [],
          );

    return Opacity(
      opacity: _enabled ? 1.0 : 0.45,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _enabled ? (_) => _setDown(true) : null,
        onTapUp: _enabled
            ? (_) {
                _setDown(false);
                HapticFeedback.lightImpact();
                widget.onPressed?.call();
              }
            : null,
        onTapCancel: _enabled ? () => _setDown(false) : null,
        child: AnimatedScale(
          scale: _down ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: AnimatedOpacity(
            opacity: _down ? 0.85 : 1.0,
            duration: const Duration(milliseconds: 120),
            child: Container(
              height: widget.height,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: decoration,
              child: widget.child ??
                  Text(
                    widget.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: widget.filled
                          ? onAccent
                          : theme.colorScheme.onSurface,
                    ),
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<T?> showWaveDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  final CapturedThemes themes = InheritedTheme.capture(
    from: context,
    to: Navigator.of(context, rootNavigator: true).context,
  );

  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: barrierDismissible
        ? MaterialLocalizations.of(context).modalBarrierDismissLabel
        : null,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (ctx, animation, secondaryAnimation) {
      return themes.wrap(
        SafeArea(child: Builder(builder: builder)),
      );
    },
    transitionBuilder: (ctx, animation, secondaryAnimation, child) {
      final CurvedAnimation curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 1.06, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}

Future<bool> showWaveConfirmDialog({
  required BuildContext context,
  String? title,
  required String message,
  String? cancelLabel,
  String? confirmLabel,
  Color? confirmColor,
  bool destructive = false,
}) async {
  final theme = Theme.of(context);
  final Color textColor = theme.colorScheme.onSurface;
  final String cancel = cancelLabel ?? 'Cancel';
  final String confirm = confirmLabel ?? 'OK';
  final Color accent =
      confirmColor ?? (destructive ? Colors.red : theme.colorScheme.primary);

  final result = await showWaveDialog<bool>(
    context: context,
    builder: (ctx) {
      return WaveDialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (title != null) ...[
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),
            ],
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: title != null ? 16 : 17,
                fontWeight: title != null ? FontWeight.w500 : FontWeight.w600,
                height: 1.35,
                color: textColor.withOpacity(title != null ? 0.82 : 1.0),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: WaveDialogButton(
                    label: cancel,
                    onPressed: () => Navigator.pop(ctx, false),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: WaveDialogButton(
                    label: confirm,
                    color: accent,
                    filled: true,
                    onPressed: () => Navigator.pop(ctx, true),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );

  return result == true;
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

class _GlassShadowPainter extends CustomPainter {
  final double radius;
  final double blur;
  final double dy;
  final Color color;

  const _GlassShadowPainter({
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
  bool shouldRepaint(covariant _GlassShadowPainter old) {
    return old.radius != radius ||
        old.blur != blur ||
        old.dy != dy ||
        old.color != color;
  }
}

class _GlassBodyPainter extends CustomPainter {
  final Color base;
  final double tint;
  final bool isDark;
  final double radius;

  const _GlassBodyPainter({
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
  bool shouldRepaint(covariant _GlassBodyPainter old) {
    return old.base != base ||
        old.tint != tint ||
        old.isDark != isDark ||
        old.radius != radius;
  }
}

class _GlassEdgePainter extends CustomPainter {
  final bool isDark;
  final double radius;

  const _GlassEdgePainter({required this.isDark, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final RRect rrect = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    _paintEdgeGlow(
      canvas,
      rrect,
      rect,
      alpha: isDark ? 0.18 : 0.55,
      passes: 5,
      step: 1.8,
      width: 2.2,
    );
    _paintRim(
      canvas,
      rrect,
      rect,
      strength: isDark ? 0.55 : 1.0,
      hairline: isDark ? 0.35 : 0.08,
    );
  }

  @override
  bool shouldRepaint(covariant _GlassEdgePainter old) {
    return old.isDark != isDark || old.radius != radius;
  }
}

Future<T?> showWaveMenu<T>({
  required BuildContext context,
  required RelativeRect position,
  required List<PopupMenuEntry<T>> items,
  ShapeBorder? shape,
}) {
  final CapturedThemes themes = InheritedTheme.capture(
    from: context,
    to: Navigator.of(context, rootNavigator: true).context,
  );
  final Offset anchor = Offset(position.left, position.top);

  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 240),
    pageBuilder: (ctx, animation, secondaryAnimation) {
      return themes.wrap(
        _WaveMenuLayer<T>(
          anchor: anchor,
          items: items,
          animation: animation,
        ),
      );
    },
    transitionBuilder: (ctx, animation, secondaryAnimation, child) => child,
  );
}

class _WaveMenuLayer<T> extends StatelessWidget {
  const _WaveMenuLayer({
    required this.anchor,
    required this.items,
    required this.animation,
  });

  final Offset anchor;
  final List<PopupMenuEntry<T>> items;
  final Animation<double> animation;

  static const double _width = 236;
  static const double _pad = 8;
  static const double _rowHeight = 48;
  static const double _dividerHeight = 9;
  static const double _margin = 12;

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    final Size screen = mq.size;

    double height = _pad * 2;
    for (final entry in items) {
      height += entry is PopupMenuDivider ? _dividerHeight : _rowHeight;
    }

    final bool openLeft = anchor.dx + _width > screen.width - _margin;
    final double maxLeft = screen.width - _width - _margin;
    final double left = (openLeft ? anchor.dx - _width : anchor.dx)
        .clamp(_margin, maxLeft < _margin ? _margin : maxLeft)
        .toDouble();

    final double topLimit = mq.padding.top + _margin;
    final double bottomLimit = screen.height - mq.padding.bottom - _margin;
    final bool openUp = anchor.dy + height > bottomLimit;
    final double maxTop = bottomLimit - height;
    final double top = (openUp ? anchor.dy - height : anchor.dy)
        .clamp(topLimit, maxTop < topLimit ? topLimit : maxTop)
        .toDouble();

    final CurvedAnimation curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned(
            left: left,
            top: top,
            width: _width,
            child: ScaleTransition(
              alignment:
                  Alignment(openLeft ? 1.0 : -1.0, openUp ? 1.0 : -1.0),
              scale: Tween<double>(begin: 0.92, end: 1.0).animate(curved),
              child: _GlassBox(
                radius: 28,
                blur: 16,
                shadowBlur: 30,
                shadowDy: 10,
                tintLight: 0.66,
                tintDark: 0.56,
                child: Padding(
                  padding: const EdgeInsets.all(_pad),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final entry in items)
                        if (entry is PopupMenuDivider)
                          const _WaveMenuDivider()
                        else if (entry is PopupMenuItem<T>)
                          _WaveMenuRow<T>(item: entry),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WaveMenuDivider extends StatelessWidget {
  const _WaveMenuDivider();

  @override
  Widget build(BuildContext context) {
    final Color onSurface = Theme.of(context).colorScheme.onSurface;
    return SizedBox(
      height: _WaveMenuLayer._dividerHeight,
      child: Center(
        child: Container(
          height: 1,
          margin: const EdgeInsets.symmetric(horizontal: 10),
          color: onSurface.withOpacity(0.10),
        ),
      ),
    );
  }
}

class _WaveMenuRow<T> extends StatefulWidget {
  const _WaveMenuRow({required this.item});

  final PopupMenuItem<T> item;

  @override
  State<_WaveMenuRow<T>> createState() => _WaveMenuRowState<T>();
}

class _WaveMenuRowState<T> extends State<_WaveMenuRow<T>> {
  bool _down = false;

  void _setDown(bool value) {
    if (_down != value) setState(() => _down = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final bool enabled = widget.item.enabled;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: enabled ? (_) => _setDown(true) : null,
      onTapUp: enabled
          ? (_) {
              _setDown(false);
              HapticFeedback.selectionClick();
              Navigator.of(context).pop<T>(widget.item.value);
            }
          : null,
      onTapCancel: () => _setDown(false),
      child: SizedBox(
        height: _WaveMenuLayer._rowHeight,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 90),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: _down
                ? (isDark
                    ? Colors.white.withOpacity(0.14)
                    : Colors.black.withOpacity(0.07))
                : Colors.transparent,
          ),
          child: Opacity(
            opacity: enabled ? 1.0 : 0.4,
            child: DefaultTextStyle.merge(
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: theme.colorScheme.onSurface,
              ),
              child: widget.item.child ?? const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassBox extends StatelessWidget {
  const _GlassBox({
    required this.radius,
    required this.blur,
    required this.shadowBlur,
    required this.shadowDy,
    required this.tintLight,
    required this.tintDark,
    required this.child,
  });

  final double radius;
  final double blur;
  final double shadowBlur;
  final double shadowDy;
  final double tintLight;
  final double tintDark;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    return Stack(
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: RepaintBoundary(
            child: CustomPaint(
              painter: _GlassShadowPainter(
                radius: radius,
                blur: shadowBlur,
                dy: shadowDy,
                color: Colors.black.withOpacity(isDark ? 0.45 : 0.18),
              ),
            ),
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
            child: CustomPaint(
              painter: _GlassBodyPainter(
                base: theme.cardColor,
                tint: isDark ? tintDark : tintLight,
                isDark: isDark,
                radius: radius,
              ),
              foregroundPainter: _GlassEdgePainter(
                isDark: isDark,
                radius: radius,
              ),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}

// this code was written by WAVES