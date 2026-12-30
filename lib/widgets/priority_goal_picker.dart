import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/storage/model/planner_model.dart';

class PriorityGoalPicker extends StatelessWidget {
  final Importance? selectedImportance;
  final ValueChanged<Importance?> onImportanceChanged;
  final List<GoalModel> goals;
  final String? selectedGoalId;
  final ValueChanged<String?> onGoalChanged;

  const PriorityGoalPicker({
    super.key,
    required this.selectedImportance,
    required this.onImportanceChanged,
    required this.goals,
    required this.selectedGoalId,
    required this.onGoalChanged,
  });

  static const double rowHeight = 44;
  static const double circleSize = 22;
  static const double emojiSize = 24;
  static const double emojiHit = 34;
  static const double itemGap = 12;
  static const double selectScale = 1.32;
  static const double edgePad =
      emojiHit * (selectScale - 1) / 2 + 4;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final hasGoals = goals.isNotEmpty;
    final labelStyle = TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: onSurface,
      height: 1.2,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(S.of(context).importance, style: labelStyle),
            if (hasGoals) ...[
              const Spacer(),
              Text(S.of(context).goalLabel, style: labelStyle),
            ],
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: rowHeight,
          child: Row(
            children: [
              _PriorityRow(
                selectedImportance: selectedImportance,
                onImportanceChanged: onImportanceChanged,
              ),
              if (hasGoals) ...[
                const SizedBox(width: 16),
                Expanded(
                  child: ClipRect(
                    child: _GoalRow(
                      goals: goals,
                      selectedGoalId: selectedGoalId,
                      onGoalChanged: onGoalChanged,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _PriorityRow extends StatelessWidget {
  final Importance? selectedImportance;
  final ValueChanged<Importance?> onImportanceChanged;

  const _PriorityRow({
    required this.selectedImportance,
    required this.onImportanceChanged,
  });

  @override
  Widget build(BuildContext context) {
    final values = Importance.values;
    final vPad =
        (PriorityGoalPicker.rowHeight - PriorityGoalPicker.circleSize) / 2;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < values.length; i++)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              final importance = values[i];
              onImportanceChanged(
                selectedImportance == importance ? null : importance,
              );
            },
            child: Padding(
              padding: EdgeInsets.only(
                top: vPad,
                bottom: vPad,
                right: i < values.length - 1 ? PriorityGoalPicker.itemGap : 0,
              ),
              child: AnimatedScale(
                scale: selectedImportance == values[i] ? 1.35 : 1.0,
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOut,
                  width: PriorityGoalPicker.circleSize,
                  height: PriorityGoalPicker.circleSize,
                  decoration: BoxDecoration(
                    color: _importanceColor(values[i]),
                    shape: BoxShape.circle,
                    boxShadow: selectedImportance == values[i]
                        ? [
                            BoxShadow(
                              color: _importanceColor(values[i])
                                  .withOpacity(0.45),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _MouseDragScrollBehavior extends MaterialScrollBehavior {
  const _MouseDragScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
        PointerDeviceKind.unknown,
      };
}

class _GoalRow extends StatefulWidget {
  final List<GoalModel> goals;
  final String? selectedGoalId;
  final ValueChanged<String?> onGoalChanged;

  const _GoalRow({
    required this.goals,
    required this.selectedGoalId,
    required this.onGoalChanged,
  });

  @override
  State<_GoalRow> createState() => _GoalRowState();
}

class _GoalRowState extends State<_GoalRow> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    if (!_controller.hasClients) return;

    final delta = event.scrollDelta.dx != 0
        ? event.scrollDelta.dx
        : event.scrollDelta.dy;
    if (delta == 0) return;

    final position = _controller.position;
    final next = (_controller.offset + delta).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    if (next != _controller.offset) {
      _controller.jumpTo(next);
    }
  }

  @override
  Widget build(BuildContext context) {
    final emojiRow = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: PriorityGoalPicker.edgePad,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < widget.goals.length; i++) ...[
            if (i > 0) const SizedBox(width: PriorityGoalPicker.itemGap),
            _GoalEmoji(
              goal: widget.goals[i],
              selected: widget.selectedGoalId == widget.goals[i].id,
              onTap: () {
                final id = widget.goals[i].id;
                widget.onGoalChanged(
                  widget.selectedGoalId == id ? null : id,
                );
              },
            ),
          ],
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final contentWidth = PriorityGoalPicker.edgePad * 2 +
            widget.goals.length * PriorityGoalPicker.emojiHit +
            (widget.goals.length - 1).clamp(0, 999) *
                PriorityGoalPicker.itemGap;
        final needsScroll = contentWidth > constraints.maxWidth;

        if (!needsScroll) {
          return Align(
            alignment: Alignment.centerRight,
            child: emojiRow,
          );
        }

        return ScrollConfiguration(
          behavior: const _MouseDragScrollBehavior(),
          child: Listener(
            onPointerSignal: _onPointerSignal,
            child: SingleChildScrollView(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              primary: false,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              child: emojiRow,
            ),
          ),
        );
      },
    );
  }
}

class _GoalEmoji extends StatelessWidget {
  final GoalModel goal;
  final bool selected;
  final VoidCallback onTap;

  const _GoalEmoji({
    required this.goal,
    required this.selected,
    required this.onTap,
  });

  static String _displayEmoji(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '🎯';

    final buffer = StringBuffer();
    for (final rune in trimmed.runes) {
      final isInvisible = (rune >= 0x200B && rune <= 0x200F) ||
          rune == 0xFEFF ||
          rune == 0x2060 ||
          (rune >= 0x2066 && rune <= 0x2069);
      if (!isInvisible) {
        buffer.writeCharCode(rune);
      }
    }

    final visible = buffer.toString().trim();
    if (visible.isEmpty) return '🎯';

    final painter = TextPainter(
      text: TextSpan(
        text: visible,
        style: const TextStyle(fontSize: PriorityGoalPicker.emojiSize, height: 1),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();

    final boxes = painter.getBoxesForSelection(
      TextSelection(baseOffset: 0, extentOffset: visible.length),
    );

    if (painter.width < 8 || boxes.isEmpty) return '🎯';

    return visible;
  }

  @override
  Widget build(BuildContext context) {
    final emoji = _displayEmoji(goal.emoji);
    final vPad =
        (PriorityGoalPicker.rowHeight - PriorityGoalPicker.emojiHit) / 2;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: vPad),
        child: AnimatedScale(
          scale: selected ? PriorityGoalPicker.selectScale : 1.0,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          child: SizedBox(
            width: PriorityGoalPicker.emojiHit,
            height: PriorityGoalPicker.emojiHit,
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  emoji,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: PriorityGoalPicker.emojiSize,
                    height: 1.0,
                    leadingDistribution: TextLeadingDistribution.even,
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

Color _importanceColor(Importance importance) {
  switch (importance) {
    case Importance.high:
      return Colors.red;
    case Importance.medium:
      return Colors.orange;
    case Importance.low:
      return Colors.green;
  }
}

// this code was written by WAVES