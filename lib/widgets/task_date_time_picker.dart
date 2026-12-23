import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:wave/generated/l10n.dart';

class TaskDateTimePicker extends StatefulWidget {
  final DateTime initialDate;
  final TimeOfDay initialTime;
  final bool allowPastDates;
  final ValueChanged<DateTime> onChanged;
  final String? placeholder;
  final bool notifyOnInit;
  final bool commitOnOpen;

  const TaskDateTimePicker({
    super.key,
    required this.initialDate,
    required this.initialTime,
    required this.onChanged,
    this.allowPastDates = false,
    this.placeholder,
    this.notifyOnInit = true,
    this.commitOnOpen = false,
  });

  @override
  State<TaskDateTimePicker> createState() => _TaskDateTimePickerState();
}

class _TaskDateTimePickerState extends State<TaskDateTimePicker>
    with TickerProviderStateMixin {
  static const int _minutesStep = 5;
  static const int _slotCount = 288;

  late DateTime _firstDate;
  late int _dayCount;
  late int _dayIndex;
  late int _minutes;
  bool _hasValue = false;
  bool _expanded = false;

  late final AnimationController _expand;
  late final AnimationController _dateZoom;
  late final AnimationController _timeZoom;

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  DateTime _dateAt(int i) =>
      DateTime(_firstDate.year, _firstDate.month, _firstDate.day + i);

  @override
  void initState() {
    super.initState();
    final today = _today;
    _firstDate = widget.allowPastDates
        ? today.subtract(const Duration(days: 365))
        : today;
    final lastDate = today.add(const Duration(days: 365));
    _dayCount = lastDate.difference(_firstDate).inDays + 1;

    final init = DateTime(
      widget.initialDate.year,
      widget.initialDate.month,
      widget.initialDate.day,
    );
    _dayIndex = init
        .difference(_firstDate)
        .inDays
        .clamp(0, _dayCount - 1)
        .toInt();

    final slot = ((widget.initialTime.hour * 60 + widget.initialTime.minute) /
            _minutesStep)
        .round()
        .clamp(0, _slotCount - 1)
        .toInt();
    _minutes = slot * _minutesStep;

    _hasValue = widget.notifyOnInit;

    _expand = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _dateZoom = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      reverseDuration: const Duration(milliseconds: 320),
    );
    _timeZoom = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      reverseDuration: const Duration(milliseconds: 320),
    );

    if (widget.notifyOnInit) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _notify();
      });
    }
  }

  @override
  void dispose() {
    _expand.dispose();
    _dateZoom.dispose();
    _timeZoom.dispose();
    super.dispose();
  }

  void _notify() {
    final d = _dateAt(_dayIndex);
    widget.onChanged(
      DateTime(d.year, d.month, d.day, _minutes ~/ 60, _minutes % 60),
    );
  }

  void _open() {
    if (_expanded) return;
    final commit = widget.commitOnOpen && !_hasValue;
    setState(() {
      _expanded = true;
      if (commit) _hasValue = true;
    });
    _expand.forward();
    if (commit) _notify();
  }

  void _onDateDragStart() {
    setState(() => _hasValue = true);
    _dateZoom.forward();
  }

  void _onDateDragEnd() {
    _dateZoom.reverse();
    _notify();
  }

  void _onTimeDragStart() {
    setState(() => _hasValue = true);
    _timeZoom.forward();
  }

  void _onTimeDragEnd() {
    _timeZoom.reverse();
    _notify();
  }

  void _onDayChanged(int i) => setState(() => _dayIndex = i);

  void _onSlotChanged(int s) => setState(() => _minutes = s * _minutesStep);

  String _two(int n) => n.toString().padLeft(2, '0');

  String _dateText(BuildContext context) {
    final d = _dateAt(_dayIndex);
    final locale = Localizations.localeOf(context).toString();
    return DateFormat.yMMMMd(locale).format(d);
  }

  String _timeText() => '${_two(_minutes ~/ 60)}:${_two(_minutes % 60)}';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final lightBg = theme.cardColor.computeLuminance() > 0.5;
    final textColor = lightBg ? const Color(0xFF111111) : Colors.white;
    final muted = textColor.withOpacity(0.4);

    final placeholder = widget.placeholder ?? S.of(context).selectDate;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.grey.withOpacity(0.4)),
      ),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeInOutCubic,
        alignment: Alignment.topCenter,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!_expanded)
              InkWell(
                onTap: _open,
                borderRadius: BorderRadius.circular(28),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_month_rounded,
                        size: 21,
                        color: textColor.withOpacity(0.65),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _hasValue
                              ? '${_dateText(context)}  ·  ${_timeText()}'
                              : placeholder,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: _hasValue
                                ? textColor
                                : textColor.withOpacity(0.55),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (_expanded)
              FadeTransition(
                opacity: _expand,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 36,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: AnimatedBuilder(
                                animation: _dateZoom,
                                builder: (context, _) {
                                  final z = Curves.easeOutCubic.transform(_dateZoom.value);
                                  return FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      _dateText(context),
                                      maxLines: 1,
                                      style: TextStyle(
                                        fontSize: lerpDouble(22, 26, z)!,
                                        fontWeight: FontWeight.w700,
                                        height: 1,
                                        color: textColor,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            AnimatedBuilder(
                              animation: _timeZoom,
                              builder: (context, _) {
                                final z = Curves.easeOutCubic.transform(_timeZoom.value);
                                return Text(
                                  _timeText(),
                                  style: TextStyle(
                                    fontSize: lerpDouble(22, 26, z)!,
                                    fontWeight: FontWeight.w700,
                                    height: 1,
                                    color: textColor,
                                    fontFeatures: const [FontFeature.tabularFigures()],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _DayStrip(
                        count: _dayCount,
                        initialIndex: _dayIndex,
                        labelOf: (i) => '${_dateAt(i).day}',
                        textColor: textColor,
                        muted: muted,
                        lightBg: lightBg,
                        onDragStart: _onDateDragStart,
                        onIndexChanged: _onDayChanged,
                        onDragEnd: _onDateDragEnd,
                      ),
                      const SizedBox(height: 8),
                      _TimeRuler(
                        slotCount: _slotCount,
                        initialSlot: _minutes ~/ _minutesStep,
                        textColor: textColor,
                        primary: theme.colorScheme.primary,
                        onDragStart: _onTimeDragStart,
                        onSlotChanged: _onSlotChanged,
                        onDragEnd: _onTimeDragEnd,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------- ЛЕНТА ДАТЫ ----------------

class _DayStrip extends StatefulWidget {
  const _DayStrip({
    required this.count,
    required this.initialIndex,
    required this.labelOf,
    required this.textColor,
    required this.muted,
    required this.lightBg,
    required this.onDragStart,
    required this.onIndexChanged,
    required this.onDragEnd,
  });

  final int count;
  final int initialIndex;
  final String Function(int) labelOf;
  final Color textColor;
  final Color muted;
  final bool lightBg;
  final VoidCallback onDragStart;
  final ValueChanged<int> onIndexChanged;
  final VoidCallback onDragEnd;

  @override
  State<_DayStrip> createState() => _DayStripState();
}

class _DayStripState extends State<_DayStrip>
    with SingleTickerProviderStateMixin {
  static const double _w = 56;
  static const double _h = 64;

  late double _pos;
  late int _index;
  late final AnimationController _snap;
  double _from = 0;
  double _to = 0;
  bool _dragging = false;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, widget.count - 1).toInt();
    _pos = _index.toDouble();
    _snap = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    )..addListener(_onSnap);
  }

  @override
  void dispose() {
    _snap.dispose();
    super.dispose();
  }

  void _onSnap() {
    if (_dragging || !mounted) return;
    setState(() {
      _pos = lerpDouble(
        _from,
        _to,
        Curves.easeOutCubic.transform(_snap.value),
      )!;
    });
  }

  void _start() {
    _snap.stop();
    _dragging = true;
    widget.onDragStart();
  }

  void _update(double dx) {
    final max = (widget.count - 1).toDouble();
    final next = (_pos - dx / _w).clamp(0.0, max).toDouble();
    setState(() => _pos = next);
    final idx = next.round();
    if (idx != _index) {
      _index = idx;
      HapticFeedback.selectionClick();
      widget.onIndexChanged(idx);
    }
  }

  void _end(double velocity) {
    final max = (widget.count - 1).toDouble();
    var target = _pos.roundToDouble();
    if (velocity.abs() > 700) {
      target = (target + (velocity > 0 ? -1 : 1)).clamp(0.0, max).toDouble();
    }
    _dragging = false;
    _from = _pos;
    _to = target;
    _index = target.round();
    widget.onIndexChanged(_index);
    _snap.forward(from: 0);
    widget.onDragEnd();
  }

  Widget _item(int i, double center) {
    final k = (1 - (i - _pos).abs() / 2.8).clamp(0.0, 1.0).toDouble();
    return Positioned(
      left: center + (i - _pos) * _w - _w / 2,
      top: 0,
      width: _w,
      height: _h,
      child: Center(
        child: Transform.scale(
          scale: 0.86 + 0.22 * k,
          child: Text(
            widget.labelOf(i),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              height: 1,
              color: Color.lerp(widget.muted, widget.textColor, k),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final center = width / 2;
        final lo = (_pos - 10).floor().clamp(0, widget.count - 1).toInt();
        final hi = (_pos + 10).ceil().clamp(0, widget.count - 1).toInt();

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragStart: (_) => _start(),
          onHorizontalDragUpdate: (d) => _update(d.delta.dx),
          onHorizontalDragEnd: (d) => _end(d.primaryVelocity ?? 0),
          onHorizontalDragCancel: () => _end(0),
          child: SizedBox(
            width: width,
            height: _h,
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                Positioned(
                  left: center - _w / 2,
                  top: 8,
                  width: _w,
                  height: _h - 16,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: widget.lightBg
                          ? Colors.white
                          : Colors.white.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: widget.lightBg
                          ? [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.07),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                  ),
                ),
                for (var i = lo; i <= hi; i++) _item(i, center),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ---------------- ЛЕНТА ВРЕМЕНИ ----------------

class _TimeRuler extends StatefulWidget {
  const _TimeRuler({
    required this.slotCount,
    required this.initialSlot,
    required this.textColor,
    required this.primary,
    required this.onDragStart,
    required this.onSlotChanged,
    required this.onDragEnd,
  });

  final int slotCount;
  final int initialSlot;
  final Color textColor;
  final Color primary;
  final VoidCallback onDragStart;
  final ValueChanged<int> onSlotChanged;
  final VoidCallback onDragEnd;

  @override
  State<_TimeRuler> createState() => _TimeRulerState();
}

class _TimeRulerState extends State<_TimeRuler>
    with TickerProviderStateMixin {
  static const double _spacing = 9;
  static const double _h = 58;

  late double _pos;
  late int _slot;
  late final AnimationController _snap;
  late final AnimationController _zoom;
  double _from = 0;
  double _to = 0;
  bool _dragging = false;

  @override
  void initState() {
    super.initState();
    _slot = widget.initialSlot.clamp(0, widget.slotCount - 1).toInt();
    _pos = _slot.toDouble();
    _snap = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    )..addListener(_onSnap);
    _zoom = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      reverseDuration: const Duration(milliseconds: 320),
    )..addListener(_refresh);
  }

  @override
  void dispose() {
    _snap.dispose();
    _zoom.dispose();
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  void _onSnap() {
    if (_dragging || !mounted) return;
    setState(() {
      _pos = lerpDouble(
        _from,
        _to,
        Curves.easeOutCubic.transform(_snap.value),
      )!;
    });
  }

  void _start() {
    _snap.stop();
    _dragging = true;
    _zoom.forward();
    widget.onDragStart();
  }

  void _update(double dx) {
    final max = (widget.slotCount - 1).toDouble();
    final next = (_pos - dx / _spacing).clamp(0.0, max).toDouble();
    setState(() => _pos = next);
    final s = next.round();
    if (s != _slot) {
      _slot = s;
      HapticFeedback.selectionClick();
      widget.onSlotChanged(s);
    }
  }

  void _end(double velocity) {
    final max = (widget.slotCount - 1).toDouble();
    var target = _pos.roundToDouble();
    if (velocity.abs() > 700) {
      target = (target + (velocity > 0 ? -1 : 1)).clamp(0.0, max).toDouble();
    }
    _dragging = false;
    _from = _pos;
    _to = target;
    _slot = target.round();
    widget.onSlotChanged(_slot);
    _snap.forward(from: 0);
    _zoom.reverse();
    widget.onDragEnd();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragStart: (_) => _start(),
          onHorizontalDragUpdate: (d) => _update(d.delta.dx),
          onHorizontalDragEnd: (d) => _end(d.primaryVelocity ?? 0),
          onHorizontalDragCancel: () => _end(0),
          child: SizedBox(
            width: width,
            height: _h,
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                CustomPaint(
                  size: Size(width, _h),
                  painter: _TimeTickPainter(
                    position: _pos,
                    zoom: _zoom.value,
                    color: widget.textColor,
                  ),
                ),
                Positioned(
                  left: width / 2 - 1,
                  top: 4,
                  bottom: 14,
                  width: 2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: widget.primary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TimeTickPainter extends CustomPainter {
  _TimeTickPainter({
    required this.position,
    required this.zoom,
    required this.color,
  });

  final double position;
  final double zoom;
  final Color color;

  static const double _spacing = 9;
  static const double _baseline = 22;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.width / 2;
    final reach = (center / _spacing).ceil() + 2;
    final lo = (position - reach).floor().clamp(0, 287).toInt();
    final hi = (position + reach).ceil().clamp(0, 287).toInt();
    final paint = Paint()..strokeCap = StrokeCap.round;

    for (var i = lo; i <= hi; i++) {
      final d = i - position;
      final x = center + d * _spacing;
      final minutes = i * 5;
      final isHour = minutes % 60 == 0;
      final isHalf = minutes % 30 == 0;

      // Приближение к центру: чем ближе к выбранному, тем крупнее штрих.
      final focus = 1 / (1 + d * d / 6);
      final m = focus * (1 + 0.5 * zoom);

      final edge = ((x < size.width - x ? x : size.width - x) / 56)
          .clamp(0.0, 1.0)
          .toDouble();

      final base = isHour ? 14.0 : (isHalf ? 9.0 : 5.0);
      final h = base + m * (isHour ? 14.0 : 9.0);

      paint
        ..color = color.withOpacity(
          (((isHour ? 0.5 : 0.25) + m * 0.5)).clamp(0.0, 1.0).toDouble() * edge,
        )
        ..strokeWidth = (isHour ? 1.2 : 0.9) + m * 0.5;

      canvas.drawLine(
        Offset(x, _baseline - h / 2),
        Offset(x, _baseline + h / 2),
        paint,
      );

      if (isHour) {
        final tp = TextPainter(
          text: TextSpan(
            text: (minutes ~/ 60).toString().padLeft(2, '0'),
            style: TextStyle(
              fontSize: 10 + m * 3,
              fontWeight: m > 0.6 ? FontWeight.w600 : FontWeight.w400,
              color: color.withOpacity(
                (0.45 + m * 0.45).clamp(0.0, 1.0).toDouble() * edge,
              ),
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(x - tp.width / 2, 42));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _TimeTickPainter old) {
    return old.position != position ||
        old.zoom != zoom ||
        old.color != color;
  }
}