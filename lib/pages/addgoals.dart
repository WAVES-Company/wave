import 'dart:math' as math;
import 'dart:ui' show lerpDouble;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart' as inset;
import 'package:intl/intl.dart' show DateFormat;
import 'package:wave/generated/l10n.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/storage/model/money_goal_model.dart';
import 'package:wave/storage/secure_goals.dart';
import 'package:wave/storage/secure_money_goals.dart';
import 'package:wave/widgets/wave_dialog.dart';

const double kGoalCreationExpandedBottomHeight = 260;
const double kGoalCreationTopHeight = 132;
const double kGoalCreationLongTopHeight = 184;
const double kGoalCreationGoalCardHeight = 100;
const double kGoalCreationMiddleHeight = 56;
const double kGoalCreationSwipeHeight = 52;
const double kGoalCreationDateBottomHeight = 220;

class AddGoals extends StatelessWidget {
  const AddGoals({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              S.of(context).tpcl,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              S.of(context).ng,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 110, 110, 110),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GoalCreationOverlay extends StatefulWidget {
  final Rect startTopRect;
  final Rect startBottomRect;
  final VoidCallback onClose;
  final ValueNotifier<double> expandProgress;
  final Future<Rect?> Function(String goalName) onGoalReady;
  final Future<Rect?> Function(GoalModel goal) onGoalSaved;
  final Future<Rect?> Function(MoneyGoalModel goal) onMoneyGoalReady;
  final VoidCallback onFlightFinished;
  final GoalModel? existingRegularGoal;
  final MoneyGoalModel? existingMoneyGoal;

  const GoalCreationOverlay({
    super.key,
    required this.startTopRect,
    required this.startBottomRect,
    required this.onClose,
    required this.expandProgress,
    required this.onGoalReady,
    required this.onGoalSaved,
    required this.onMoneyGoalReady,
    required this.onFlightFinished,
    this.existingRegularGoal,
    this.existingMoneyGoal,
  });

  bool get isEditing =>
      existingRegularGoal != null || existingMoneyGoal != null;

  @override
  State<GoalCreationOverlay> createState() => _GoalCreationOverlayState();
}

class _GoalCreationOverlayState extends State<GoalCreationOverlay>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _transferController;
  late final AnimationController _noticeController;
  late final AnimationController _stepSizeController;
  double _topH = kGoalCreationTopHeight;
  double _bottomH = 150;
  double _topInset = 16;
  double _topHFrom = kGoalCreationTopHeight;
  double _bottomHFrom = 150;
  double _topInsetFrom = 16;
  double _topHTo = kGoalCreationTopHeight;
  double _bottomHTo = 150;
  double _topInsetTo = 16;
  late final Animation<Offset> _noticeSlide;

  late final Animation<double> _expand;
  late final Animation<double> _topContent;
  late final Animation<double> _bottomContent;
  late final Animation<double> _scrim;

  bool _closing = false;
  bool _isTransferring = false;
  bool _goalSaved = false;
  MoneyGoalModel? _savedMoneyGoal;

  double _swipeProgress = 0;
  Rect? _cardStartRect;
  Rect? _cardTargetRect;

  final GlobalKey _previewCardKey = GlobalKey();

  int step = 0;
  bool isMoneyGoal = false;

  bool isEditingGoalName = false;
  String goalName = '';
  final TextEditingController goalNameController = TextEditingController();

  String goalEmoji = '';
  final TextEditingController goalEmojiController = TextEditingController();
  final FocusNode emojiFocusNode = FocusNode();

  String goalDate = '';
  DateTime? _pickedDate;
  String? _notice;
  int _noticeToken = 0;
  String targetAmountText = '';
  String currentAmountText = '';
  final TextEditingController targetAmountController = TextEditingController();
  final TextEditingController currentAmountController = TextEditingController();

  String selectedCurrency = '\$';
  static const List<String> currencies = ['\$', '₽', '€', '£', '¥'];

  bool get _isEditing => widget.isEditing;

  DateTime? _parseExistingDate(String dateStr) {
    try {
      final parts = dateStr.split('.');
      if (parts.length != 3) return null;
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
    } catch (_) {
      return null;
    }
  }

  void _seedFromExisting() {
    final regular = widget.existingRegularGoal;
    if (regular != null) {
      isMoneyGoal = false;
      step = 1;
      goalName = regular.name;
      goalEmoji = regular.emoji;
      goalDate = regular.date;
      _pickedDate = _parseExistingDate(regular.date);
      goalNameController.text = goalName;
      goalEmojiController.text = goalEmoji;
      return;
    }

    final money = widget.existingMoneyGoal;
    if (money != null) {
      isMoneyGoal = true;
      step = 0;
      selectedCurrency = money.currency;
      targetAmountText = _formatMoney(money.targetAmount);
      currentAmountText = _formatMoney(money.currentAmount);
      goalDate = money.targetDate;
      _pickedDate = _parseExistingDate(money.targetDate);
      targetAmountController.text = targetAmountText;
      currentAmountController.text = currentAmountText;
    }
  }

  @override
  void initState() {
    super.initState();
    _seedFromExisting();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 560),
      reverseDuration: const Duration(milliseconds: 340),
    );

    _transferController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 920),
    );

    _noticeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
      reverseDuration: const Duration(milliseconds: 240),
    );
    _noticeSlide = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _noticeController,
            curve: Curves.easeOutCubic,
          ),
        );

    _stepSizeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
    _stepSizeController.addListener(_tickStepSize);

    _expand = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeOutCubic,
    );

    _topContent = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.42, 1.0, curve: Curves.easeOutCubic),
      reverseCurve: const Interval(0.0, 0.58, curve: Curves.easeInCubic),
    );

    _bottomContent = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 1.0, curve: Curves.easeOutCubic),
      reverseCurve: const Interval(0.0, 0.5, curve: Curves.easeInCubic),
    );

    _scrim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
      reverseCurve: const Interval(0.2, 1.0, curve: Curves.easeIn),
    );

    _expand.addListener(_syncExpandProgress);
    widget.expandProgress.value = 0;
    _controller.forward();
  }

  void _syncExpandProgress() {
    widget.expandProgress.value = _expand.value;
  }

  void _tickStepSize() {
    final t = Curves.easeOutCubic.transform(_stepSizeController.value);
    _topH = lerpDouble(_topHFrom, _topHTo, t)!;
    _bottomH = lerpDouble(_bottomHFrom, _bottomHTo, t)!;
    _topInset = lerpDouble(_topInsetFrom, _topInsetTo, t)!;
  }

  @override
  void dispose() {
    _expand.removeListener(_syncExpandProgress);
    _stepSizeController.removeListener(_tickStepSize);
    _controller.dispose();
    _transferController.dispose();
    _noticeController.dispose();
    _stepSizeController.dispose();
    goalNameController.dispose();
    goalEmojiController.dispose();
    emojiFocusNode.dispose();
    targetAmountController.dispose();
    currentAmountController.dispose();
    super.dispose();
  }

  void _focusEmojiField() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && step == 2 && !isMoneyGoal && !_closing) {
        emojiFocusNode.requestFocus();
      }
    });
  }

  Future<void> _close({bool afterFlight = false}) async {
    if (_closing) return;
    _closing = true;
    emojiFocusNode.unfocus();

    if (afterFlight) {
      setState(() {
        _cardStartRect = null;
        _cardTargetRect = null;
      });
      await _controller.reverse();
      if (!mounted) return;
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
      widget.expandProgress.value = 0;
      widget.onClose();
      return;
    }

    await _controller.reverse();
    if (!mounted) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    widget.expandProgress.value = 0;
    widget.onClose();
  }

  Future<void> _snapSwipeBack() async {
    if (_swipeProgress <= 0) return;

    final start = _swipeProgress;
    final anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );
    final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);

    void tick() {
      if (!mounted) return;
      setState(() => _swipeProgress = start * (1.0 - curved.value));
    }

    curved.addListener(tick);
    await anim.forward();
    curved.removeListener(tick);
    anim.dispose();

    if (mounted) setState(() => _swipeProgress = 0);
  }

  Future<void> _hideNotice(int token) async {
    if (!mounted || token != _noticeToken || _notice == null) return;
    await _noticeController.reverse();
    if (!mounted || token != _noticeToken) return;
    setState(() => _notice = null);
  }

  void _showError(String message) {
    final token = ++_noticeToken;
    setState(() => _notice = message);
    _noticeController.forward(from: 0);
    Future<void>.delayed(const Duration(seconds: 2), () {
      _hideNotice(token);
    });
  }

  double? _parseAmount(String value) {
    return double.tryParse(value.trim().replaceAll(',', '.'));
  }

  String _formatMoney(double amount) {
    return amount == amount.truncateToDouble()
        ? amount.toInt().toString()
        : amount.toString();
  }

  DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}.'
      '${d.month.toString().padLeft(2, '0')}.'
      '${d.year}';
  void _prepareDateStep() {
    _pickedDate ??= _today();
    goalDate = _formatDate(_pickedDate!);
  }

  void _onDatePicked(DateTime date) {
    setState(() {
      _pickedDate = date;
      goalDate = _formatDate(date);
    });
  }

  (String, String) _titles(BuildContext context) {
    if (isMoneyGoal) {
      switch (step) {
        case 0:
          return (S.of(context).clol, S.of(context).vpsum);
        case 1:
          return (S.of(context).ckolnak, S.of(context).canSkip);
        case 2:
          return (S.of(context).vbdt, S.of(context).moneyDateSub);
        case 3:
          return (S.of(context).moneyReady, S.of(context).swipeToAdd);
        default:
          return ('', '');
      }
    }

    switch (step) {
      case 0:
        return (S.of(context).tpcl, S.of(context).ng);
      case 1:
        return (S.of(context).naz, S.of(context).vvpv);
      case 2:
        return (S.of(context).em, S.of(context).kbrsn);
      case 3:
        return (S.of(context).vbdt, S.of(context).goalDateSub);
      case 4:
        return (S.of(context).goalReady, S.of(context).swipeToAdd);
      default:
        return ('', '');
    }
  }

  Future<void> _selectRegularGoal() async {
    if (_closing) return;
    setState(() {
      isMoneyGoal = false;
      step = 1;
    });
  }

  Future<void> _selectMoneyGoal() async {
    if (_closing) return;
    setState(() {
      isMoneyGoal = true;
      step = 0;
    });
  }

  Future<void> _goBackStep() async {
    if (isMoneyGoal) {
      if (step == 0) {
        await _close();
      } else {
        setState(() {
          step--;
          _swipeProgress = 0;
          if (step == 2) _prepareDateStep();
        });
      }
      return;
    }

    if (step <= 0 || (_isEditing && step == 1)) {
      await _close();
      return;
    }

    if (step == 2) {
      emojiFocusNode.unfocus();
      setState(() => step = 1);
      return;
    }

    if (step == 3) {
      setState(() => step = 2);
      _focusEmojiField();
      return;
    }

    if (step == 4) {
      setState(() {
        step = 3;
        _swipeProgress = 0;
        _isTransferring = false;
        _prepareDateStep();
      });
      return;
    }

    setState(() => step = 0);
  }

  Future<void> _onContinue() async {
    if (isMoneyGoal) {
      if (step == 0) {
        final target = _parseAmount(targetAmountController.text);
        if (target == null || target <= 0) {
          _showError(S.of(context).vvedznach);
          return;
        }

        setState(() {
          targetAmountText = targetAmountController.text.trim();
          step = 1;
        });
        return;
      }

      if (step == 1) {
        final target = _parseAmount(targetAmountText) ?? 0;
        final current = currentAmountController.text.trim().isEmpty
            ? 0.0
            : _parseAmount(currentAmountController.text);

        if (current == null || current < 0) {
          _showError(S.of(context).vvedznach);
          return;
        }
        if (current > target) {
          _showError(S.of(context).nakbols);
          return;
        }

        setState(() {
          currentAmountText = currentAmountController.text.trim();
          _prepareDateStep();
          step = 2;
        });
        return;
      }

      if (step == 2) {
        if (goalDate.isEmpty) {
          _showError(S.of(context).vvedznach);
          return;
        }
        setState(() {
          step = 3;
          _swipeProgress = 0;
        });
      }
      return;
    }

    if (step == 1) {
      final name = goalNameController.text.trim();
      if (name.isEmpty) {
        _showError(S.of(context).vvedznach);
        return;
      }

      setState(() {
        goalName = name;
        isEditingGoalName = false;
        step = 2;
      });
      _focusEmojiField();
      return;
    }

    if (step == 2) {
      if (goalEmoji.trim().isEmpty) {
        _showError(S.of(context).vvedznach);
        return;
      }

      emojiFocusNode.unfocus();
      setState(() {
        _prepareDateStep();
        step = 3;
      });
      return;
    }

    if (step == 3) {
      if (goalDate.isEmpty) {
        _showError(S.of(context).vvedznach);
        return;
      }

      emojiFocusNode.unfocus();
      setState(() {
        step = 4;
        _swipeProgress = 0;
      });
    }
  }

  Future<void> _skipStep() async {
    if (isMoneyGoal && step == 1) {
      setState(() {
        currentAmountText = '';
        currentAmountController.clear();
        _prepareDateStep();
        step = 2;
      });
      return;
    }

    if (isMoneyGoal && step == 2) {
      setState(() {
        goalDate = '';
        step = 3;
        _swipeProgress = 0;
      });
      return;
    }

    if (!isMoneyGoal && step == 3) {
      setState(() {
        goalDate = '';
        step = 4;
        _swipeProgress = 0;
      });
    }
  }

  Future<void> _startGoalTransfer() async {
    if (_isTransferring || _closing) return;

    final previewContext = _previewCardKey.currentContext;
    if (previewContext == null) return;

    final previewObject = previewContext.findRenderObject();
    if (previewObject is! RenderBox) return;

    final overlayObject = context.findRenderObject();
    if (overlayObject is! RenderBox) return;

    final globalStart = previewObject.localToGlobal(Offset.zero);
    final localStart = overlayObject.globalToLocal(globalStart);
    _cardStartRect = localStart & previewObject.size;

    HapticFeedback.lightImpact();
    setState(() {
      _isTransferring = true;
      _swipeProgress = 1;
    });

    if (!_goalSaved) {
      try {
        if (isMoneyGoal) {
          final targetAmount = _parseAmount(targetAmountText) ?? 0;
          final currentAmount = _parseAmount(currentAmountText) ?? 0;
          final progress = targetAmount > 0
              ? (currentAmount / targetAmount).clamp(0.0, 1.0)
              : 0.0;

          final existingMoney = widget.existingMoneyGoal;
          if (existingMoney != null) {
            final updated = existingMoney.copyWith(
              targetAmount: targetAmount,
              currentAmount: currentAmount,
              currency: selectedCurrency,
              targetDate: goalDate,
              progress: progress,
            );
            await SecureMoneyGoalsStorageService.updateGoal(updated);
            _savedMoneyGoal = updated;
          } else {
            final savedGoal = MoneyGoalModel(
              targetAmount: targetAmount,
              currentAmount: currentAmount,
              currency: selectedCurrency,
              targetDate: goalDate,
              progress: progress,
            );
            await SecureMoneyGoalsStorageService.saveGoal(savedGoal);
            _savedMoneyGoal = savedGoal;
          }
        } else {
          final existingRegular = widget.existingRegularGoal;
          if (existingRegular != null) {
            await SecureGoalsStorageService.updateGoal(
              existingRegular.copyWith(
                name: goalName,
                emoji: goalEmoji,
                date: goalDate,
              ),
            );
          } else {
            await SecureGoalsStorageService.saveGoal(
              GoalModel(
                name: goalName,
                emoji: goalEmoji,
                date: goalDate,
                progress: 0.0,
              ),
            );
          }
        }
        _goalSaved = true;
      } catch (_) {
        if (!mounted) return;
        setState(() {
          _isTransferring = false;
          _swipeProgress = 0;
        });
        _showError(S.of(context).saveGoalFail);
        return;
      }
    }

    if (!mounted) return;

    if (_isEditing) {
      await _close();
      return;
    }

    await WidgetsBinding.instance.endOfFrame;

    Rect? target;
    try {
      if (isMoneyGoal) {
        final savedGoal = _savedMoneyGoal;
        target = savedGoal == null
            ? null
            : await widget.onMoneyGoalReady(savedGoal);
      } else {
        target = await widget.onGoalReady(goalName);
      }
    } catch (_) {
      target = null;
    }

    if (!mounted) return;

    if (target == null) {
      setState(() {
        _isTransferring = false;
        _swipeProgress = 0;
        _cardStartRect = null;
        _cardTargetRect = null;
      });
      _transferController.reset();
      widget.onFlightFinished();
      _showError(S.of(context).goalCardNotFound);
      return;
    }

    setState(() => _cardTargetRect = target);
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _transferController.forward(from: 0);
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    widget.onFlightFinished();

    await Future<void>.delayed(const Duration(milliseconds: 120));
    if (!mounted) return;
    await _close(afterFlight: true);
  }

  Widget _oldStyleButton({
    required String label,
    required VoidCallback onTap,
    EdgeInsetsGeometry margin = EdgeInsets.zero,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin,
        constraints: const BoxConstraints(minHeight: 50),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).shadowColor,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _panelShell({required BorderRadius radius, required Widget child}) {
    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).shadowColor,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        clipBehavior: Clip.none,
        child: Material(
          type: MaterialType.transparency,
          borderRadius: radius,
          child: child,
        ),
      ),
    );
  }

  double _bottomHeightForStep() {
    if (isMoneyGoal) {
      switch (step) {
        case 0:
          return 236;
        case 1:
          return 180;
        case 2:
          return kGoalCreationDateBottomHeight;
        case 3:
          return kGoalCreationSwipeHeight;
        default:
          return 180;
      }
    }

    switch (step) {
      case 0:
        return 150;
      case 1:
      case 2:
        return 180;
      case 3:
        return kGoalCreationDateBottomHeight;
      case 4:
        return kGoalCreationSwipeHeight;
      default:
        return 150;
    }
  }

  double _topHeightForStep() {
    final preview = (isMoneyGoal && step == 3) || (!isMoneyGoal && step == 4);
    if (preview) return kGoalCreationGoalCardHeight;
    if (isMoneyGoal && step == 0) return kGoalCreationLongTopHeight;
    return kGoalCreationTopHeight;
  }

  Widget _goalPreviewCard({Key? key}) {
    if (isMoneyGoal) {
      final target = _parseAmount(targetAmountText) ?? 0;
      final current = _parseAmount(currentAmountText) ?? 0;
      final progress = target > 0 ? (current / target).clamp(0.0, 1.0) : 0.0;

      return Container(
        key: key,
        constraints: const BoxConstraints(minHeight: 100),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).shadowColor,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(34),
          child: Container(
            constraints: const BoxConstraints(minHeight: 100),
            padding: const EdgeInsets.only(left: 25, right: 10),
            color: Theme.of(context).cardColor,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('💰', style: TextStyle(fontSize: 17)),
                          const SizedBox(width: 5),
                          Text(
                            S.of(context).nak,
                            style: const TextStyle(fontSize: 17),
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              '$selectedCurrency${_formatMoney(target)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 17),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 6,
                            backgroundColor: Colors.grey.withOpacity(0.2),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.blue,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            '${(progress * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 110, 110, 110),
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Text(
                            '•',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 110, 110, 110),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            S.of(context).dd,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 110, 110, 110),
                            ),
                          ),
                          Flexible(
                            child: Text(
                              goalDate,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 110, 110, 110),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 48,
                  height: 48,
                  decoration: inset.BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).cardColor,
                    boxShadow: [
                      inset.BoxShadow(
                        color: Theme.of(context).shadowColor,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                        inset: true,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text('>', style: TextStyle(fontSize: 24)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final dateText = goalDate;

    return Container(
      key: key,
      constraints: const BoxConstraints(minHeight: 100),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(34),
        child: Container(
          constraints: const BoxConstraints(minHeight: 100),
          padding: const EdgeInsets.only(left: 25, right: 10),
          color: Theme.of(context).cardColor,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(
                          goalEmoji.isEmpty ? '🎯' : goalEmoji,
                          style: const TextStyle(fontSize: 17),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            goalName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 17),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: const LinearProgressIndicator(
                          value: 0,
                          minHeight: 6,
                          backgroundColor: Color(0x33888888),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.blue,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Text(
                          '0%',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 110, 110, 110),
                          ),
                        ),
                        if (dateText.isNotEmpty) ...[
                          const SizedBox(width: 5),
                          const Text(
                            '•',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 110, 110, 110),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            S.of(context).dd,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 110, 110, 110),
                            ),
                          ),
                          Text(
                            dateText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 110, 110, 110),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                width: 48,
                height: 48,
                decoration: inset.BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).cardColor,
                  boxShadow: [
                    inset.BoxShadow(
                      color: Theme.of(context).shadowColor,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                      inset: true,
                    ),
                  ],
                ),
                child: const Center(
                  child: Text('>', style: TextStyle(fontSize: 24)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwipeSlider() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final thumb =
            constraints.maxHeight.isFinite && constraints.maxHeight > 0
            ? constraints.maxHeight
            : kGoalCreationSwipeHeight;
        final travel = (width - thumb).clamp(0.0, width);
        final p = _swipeProgress.clamp(0.0, 1.0);
        final fillWidth = thumb + p * travel;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragUpdate: (details) {
            if (_isTransferring || travel <= 0) return;
            final next = (_swipeProgress + details.delta.dx / travel).clamp(
              0.0,
              1.0,
            );
            final crossed = _swipeProgress < 0.82 && next >= 0.82;
            setState(() => _swipeProgress = next);
            if (crossed) HapticFeedback.selectionClick();
          },
          onHorizontalDragEnd: (details) {
            if (_isTransferring) return;
            final velocity = details.primaryVelocity ?? 0;
            if (_swipeProgress >= 0.82 || velocity > 900) {
              _startGoalTransfer();
            } else {
              _snapSwipeBack();
            }
          },
          child: SizedBox(
            height: thumb,
            width: width,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 40),
                  curve: Curves.easeOut,
                  width: fillWidth,
                  height: thumb,
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withOpacity(0.16)
                        : Colors.blue.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(thumb / 2),
                  ),
                ),
                Center(
                  child: Opacity(
                    opacity: (1.0 - p * 1.45).clamp(0.0, 1.0),
                    child: Text(
                      _isEditing ? S.of(context).izmen : S.of(context).addGoal,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? Colors.white.withOpacity(0.5)
                            : const Color.fromARGB(255, 110, 110, 110),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: p * travel,
                  top: 0,
                  width: thumb,
                  height: thumb,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: isDark
                            ? [
                                Colors.white.withOpacity(0.15),
                                Colors.white.withOpacity(0.04),
                              ]
                            : [
                                Colors.white.withOpacity(0.9),
                                Colors.white.withOpacity(0.55),
                              ],
                      ),
                      border: Border.all(
                        color: Colors.white.withOpacity(isDark ? 0.22 : 0.7),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isDark ? 0.35 : 0.08),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.chevron_right_rounded,
                      size: 26,
                      color: isDark
                          ? Colors.white.withOpacity(0.9)
                          : const Color.fromARGB(255, 80, 80, 80),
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

  Widget _topPanel({required double expand, required double content}) {
    final plusOpacity = (1.0 - expand * 1.35).clamp(0.0, 1.0);
    final titles = _titles(context);
    final previewStep = isMoneyGoal ? step == 3 : step == 4;

    if (previewStep) {
      return Opacity(
        opacity: _isTransferring ? 0 : content,
        child: _goalPreviewCard(key: _previewCardKey),
      );
    }

    return _panelShell(
      radius: BorderRadius.circular(lerpDouble(24, 34, expand)!),
      child: Stack(
        alignment: Alignment.center,
        children: [
          IgnorePointer(
            child: Opacity(
              opacity: plusOpacity,
              child: const Icon(Icons.add, size: 26),
            ),
          ),
          Opacity(
            opacity: content,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.center,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: constraints.maxWidth,
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeInCubic,
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.08),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                        child: Column(
                          key: ValueKey('${isMoneyGoal}_$step'),
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              titles.$1,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                              ),
                            ),
                            Text(
                              titles.$2,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Color.fromARGB(255, 110, 110, 110),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _middleNavPanel({required double content}) {
    final showSkip =
        (!isMoneyGoal && step == 3) ||
        (isMoneyGoal && (step == 1 || step == 2));

    return Opacity(
      opacity: content,
      child: _panelShell(
        radius: BorderRadius.circular(34),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              IconButton(
                onPressed: _goBackStep,
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const Spacer(),
              if (showSkip)
                SizedBox(
                  width: 88,
                  child: WaveDialogButton(
                    label: S.of(context).skip,
                    height: 36,
                    onPressed: _skipStep,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _amountField({
    required TextEditingController controller,
    required String hint,
    required bool showCurrency,
    required VoidCallback onCurrencyTap,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 60),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(34),
        border: Border.all(color: Colors.grey.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
          ),
          if (showCurrency)
            GestureDetector(
              onTap: onCurrencyTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Text(
                  selectedCurrency,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _currencySelector() {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.withOpacity(0.25)),
      ),
      child: Row(
        children: currencies.map((currency) {
          final selected = selectedCurrency == currency;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selectedCurrency = currency),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  color: selected
                      ? Theme.of(context).shadowColor.withOpacity(0.18)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Center(
                  child: Text(
                    currency,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: selected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBottomStepContent() {
    if (isMoneyGoal) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (step == 0) ...[
              _amountField(
                controller: targetAmountController,
                hint: S.of(context).vvedsum,
                showCurrency: true,
                onCurrencyTap: () {},
              ),
              const SizedBox(height: 12),
              _currencySelector(),
              const SizedBox(height: 12),
              _oldStyleButton(label: S.of(context).pro, onTap: _onContinue),
            ],
            if (step == 1) ...[
              _amountField(
                controller: currentAmountController,
                hint: S.of(context).vvedsum,
                showCurrency: true,
                onCurrencyTap: () {},
              ),
              const SizedBox(height: 20),
              _oldStyleButton(label: S.of(context).pro, onTap: _onContinue),
            ],
            if (step == 2) ...[
              GoalDatePicker(
                initialDate: _pickedDate ?? _today(),
                onChanged: _onDatePicked,
              ),
              const SizedBox(height: 20),
              _oldStyleButton(label: S.of(context).pro, onTap: _onContinue),
            ],
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (step == 0) ...[
            _oldStyleButton(label: S.of(context).ob, onTap: _selectRegularGoal),
            const SizedBox(height: 10),
            _oldStyleButton(label: S.of(context).den, onTap: _selectMoneyGoal),
          ],
          if (step == 1) ...[
            GestureDetector(
              onTap: () {
                setState(() {
                  isEditingGoalName = true;
                  goalNameController.text = goalName;
                });
              },
              child: Container(
                constraints: const BoxConstraints(minHeight: 60),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(34),
                  border: Border.all(color: Colors.grey.withOpacity(0.4)),
                ),
                child: Center(
                  child: isEditingGoalName
                      ? TextField(
                          controller: goalNameController,
                          textCapitalization: TextCapitalization.sentences,
                          autofocus: true,
                          textAlign: TextAlign.center,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                          ),
                          onChanged: (value) => goalName = value,
                          onSubmitted: (_) =>
                              setState(() => isEditingGoalName = false),
                        )
                      : Text(
                          goalName.isEmpty ? S.of(context).vdnz : goalName,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Color.fromARGB(255, 110, 110, 110),
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            _oldStyleButton(label: S.of(context).pro, onTap: _onContinue),
          ],
          if (step == 2) ...[
            GestureDetector(
              onTap: emojiFocusNode.requestFocus,
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(34),
                  border: Border.all(color: Colors.grey.withOpacity(0.4)),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        child: goalEmoji.isEmpty
                            ? const Icon(
                                Icons.emoji_emotions_outlined,
                                key: ValueKey('empty_emoji'),
                                size: 28,
                                color: Color.fromARGB(255, 160, 160, 160),
                              )
                            : Text(
                                goalEmoji,
                                key: ValueKey(goalEmoji),
                                style: const TextStyle(fontSize: 28),
                              ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      child: SizedBox(
                        width: 1,
                        height: 1,
                        child: Opacity(
                          opacity: 0,
                          child: TextField(
                            controller: goalEmojiController,
                            focusNode: emojiFocusNode,
                            showCursor: false,
                            style: const TextStyle(
                              color: Colors.transparent,
                              fontSize: 1,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              isCollapsed: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                            onChanged: (value) {
                              final trimmed = value.trim();
                              if (trimmed.isEmpty) {
                                if (goalEmoji.isNotEmpty) {
                                  setState(() => goalEmoji = '');
                                }
                                return;
                              }

                              final firstEmoji = trimmed.characters.first;
                              if (goalEmoji != firstEmoji) {
                                setState(() => goalEmoji = firstEmoji);
                              }
                              if (goalEmojiController.text != firstEmoji) {
                                goalEmojiController.value = TextEditingValue(
                                  text: firstEmoji,
                                  selection: TextSelection.collapsed(
                                    offset: firstEmoji.length,
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            _oldStyleButton(label: S.of(context).pro, onTap: _onContinue),
          ],
          if (step == 3) ...[
            GoalDatePicker(
              initialDate: _pickedDate ?? _today(),
              onChanged: _onDatePicked,
            ),
            const SizedBox(height: 20),
            _oldStyleButton(label: S.of(context).pro, onTap: _onContinue),
          ],
        ],
      ),
    );
  }

  Widget _bottomPanelContent() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 320),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      layoutBuilder: (current, previous) {
        return Stack(
          alignment: Alignment.topCenter,
          children: [
            ...previous,
            if (current != null) current,
          ],
        );
      },
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: KeyedSubtree(
        key: ValueKey('${isMoneyGoal}_$step'),
        child: _buildBottomStepContent(),
      ),
    );
  }

  Widget _bottomPanel({required double expand, required double content}) {
    final previewStep = isMoneyGoal ? step == 3 : step == 4;

    return _panelShell(
      radius: BorderRadius.circular(34),
      child: Opacity(
        opacity: content,
        child: previewStep
            ? _buildSwipeSlider()
            : SingleChildScrollView(child: _bottomPanelContent()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenSize = media.size;
    final keyboardInset = media.viewInsets.bottom;
    final previewStep = isMoneyGoal ? step == 3 : step == 4;
    final nextTop = _topHeightForStep();
    final nextBottom = _bottomHeightForStep();
    final nextInset = previewStep ? 20.0 : 16.0;
    if (nextTop != _topHTo ||
        nextBottom != _bottomHTo ||
        nextInset != _topInsetTo) {
      _topHFrom = _topH;
      _bottomHFrom = _bottomH;
      _topInsetFrom = _topInset;
      _topHTo = nextTop;
      _bottomHTo = nextBottom;
      _topInsetTo = nextInset;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _stepSizeController.forward(from: 0);
      });
    }
    final topY = widget.startTopRect.top;

    return Material(
      type: MaterialType.transparency,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _controller,
          _transferController,
          _stepSizeController,
        ]),
        builder: (context, child) {
          final expand = _expand.value;
          final topContent = _topContent.value;
          final bottomContent = _bottomContent.value;
          final transferT = Curves.easeInOutCubic.transform(
            _transferController.value,
          );
          final transferFade = Curves.easeIn.transform(
            (_transferController.value / 0.85).clamp(0.0, 1.0),
          );
          final scrimOpacity =
              (previewStep ? 0.32 : 0.14) * _scrim.value * (1.0 - transferFade);

          final targetTopRect = Rect.fromLTRB(
            _topInset,
            topY,
            screenSize.width - _topInset,
            topY + _topH,
          );
          final topRect = Rect.lerp(
            widget.startTopRect,
            targetTopRect,
            expand,
          )!;

          final bottomEdge = math.min(
                widget.startBottomRect.bottom,
                screenSize.height,
              ) -
              keyboardInset;
          final targetBottomRect = Rect.fromLTRB(
            16,
            bottomEdge - _bottomH,
            screenSize.width - 16,
            bottomEdge,
          );
          final bottomRect = Rect.lerp(
            widget.startBottomRect,
            targetBottomRect,
            expand,
          )!;

          final middleTop = bottomRect.top - 12 - kGoalCreationMiddleHeight;
          final middleRect = Rect.fromLTRB(
            16,
            middleTop,
            screenSize.width - 16,
            middleTop + kGoalCreationMiddleHeight,
          );

          final hideChrome = _isTransferring;

          return Opacity(
            opacity: expand.clamp(0.0, 1.0),
            child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: GestureDetector(
                  onTap: () {},
                  child: ColoredBox(
                    color: Colors.black.withOpacity(scrimOpacity),
                  ),
                ),
              ),
              Positioned.fromRect(
                rect: topRect,
                child: IgnorePointer(
                  ignoring: hideChrome,
                  child: _topPanel(expand: expand, content: topContent),
                ),
              ),
              if (expand > 0.2)
                Positioned.fromRect(
                  rect: middleRect,
                  child: Opacity(
                    opacity: hideChrome ? (1.0 - transferFade) : 1,
                    child: IgnorePointer(
                      ignoring: hideChrome,
                      child: _middleNavPanel(content: bottomContent),
                    ),
                  ),
                ),
              if (_notice != null)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom:
                      screenSize.height -
                      (expand > 0.2 ? middleRect.top : bottomRect.top) +
                      12,
                  child: FadeTransition(
                    opacity: _noticeController,
                    child: SlideTransition(
                      position: _noticeSlide,
                      child: GestureDetector(
                        onTap: () => _hideNotice(_noticeToken),
                        child: Material(
                          color: Colors.black,
                          elevation: 6,
                          shadowColor: Colors.black,
                          borderRadius: BorderRadius.circular(34),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                            child: Text(
                              _notice!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              Positioned.fromRect(
                rect: bottomRect,
                child: Opacity(
                  opacity: hideChrome ? (1.0 - transferFade) : 1,
                  child: IgnorePointer(
                    ignoring: hideChrome,
                    child: _bottomPanel(expand: expand, content: bottomContent),
                  ),
                ),
              ),
              if (_isTransferring &&
                  _cardStartRect != null &&
                  _cardTargetRect != null)
                Builder(
                  builder: (context) {
                    final rect = Rect.lerp(
                      _cardStartRect,
                      _cardTargetRect,
                      transferT,
                    )!;
                    final scale = 1.0 + 0.03 * math.sin(math.pi * transferT);

                    return Positioned(
                      left: rect.left,
                      top: rect.top,
                      width: rect.width,
                      height: rect.height,
                      child: Transform.scale(
                        scale: scale,
                        child: _goalPreviewCard(),
                      ),
                    );
                  },
                ),
            ],
          ),
          );
        },
      ),
    );
  }
}

class GoalDatePicker extends StatefulWidget {
  const GoalDatePicker({
    super.key,
    required this.initialDate,
    required this.onChanged,
  });

  final DateTime initialDate;
  final ValueChanged<DateTime> onChanged;

  @override
  State<GoalDatePicker> createState() => _GoalDatePickerState();
}

class _GoalDatePickerState extends State<GoalDatePicker>
    with TickerProviderStateMixin {
  static const int _days = 365;
  static const double _itemWidth = 56;
  static const double _rulerHeight = 64;
  late final DateTime _today;
  late final AnimationController _snap;
  late final AnimationController _zoom;
  late final List<String> _labels;
  late int _index;
  double _pos = 0;
  double _snapFrom = 0;
  double _snapTo = 0;
  bool _dragging = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _today = DateTime(now.year, now.month, now.day);
    _labels = List.generate(_days, (i) {
      final d = DateTime(_today.year, _today.month, _today.day + i);
      return '${d.day}';
    });

    final initial = widget.initialDate;
    final diff = DateTime.utc(initial.year, initial.month, initial.day)
        .difference(DateTime.utc(_today.year, _today.month, _today.day))
        .inDays;
    _index = diff.clamp(0, _days - 1);
    _pos = _index.toDouble();
    _snapTo = _pos;

    _snap = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    )..addListener(_onSnapTick);

    _zoom = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      reverseDuration: const Duration(milliseconds: 320),
    );
  }

  @override
  void dispose() {
    _snap.removeListener(_onSnapTick);
    _snap.dispose();
    _zoom.dispose();
    super.dispose();
  }

  DateTime _dateAt(int i) =>
      DateTime(_today.year, _today.month, _today.day + i);

  void _bumpIndex(int next) {
    if (next == _index) return;
    _index = next;
    HapticFeedback.selectionClick();
  }

  void _onDragStart() {
    _snap.stop();
    _zoom.forward();
    setState(() => _dragging = true);
  }

  void _onDragUpdate(double dx) {
    final max = (_days - 1).toDouble();
    setState(() {
      _pos = (_pos - dx / _itemWidth).clamp(0.0, max);
      _bumpIndex(_pos.round());
    });
  }

  void _onDragEnd(double velocity) {
    final max = (_days - 1).toDouble();
    var target = _pos.roundToDouble();
    if (velocity.abs() > 700) {
      target = (target + (velocity > 0 ? -1 : 1)).clamp(0, max);
    }
    _snapFrom = _pos;
    _snapTo = target.clamp(0, max);
    _dragging = false;
    _bumpIndex(_snapTo.round());
    widget.onChanged(_dateAt(_index));
    _zoom.reverse();
    _snap.forward(from: 0);
  }

  void _onSnapTick() {
    if (_dragging || !mounted) return;
    final t = Curves.easeOutCubic.transform(_snap.value);
    setState(() {
      _pos = lerpDouble(_snapFrom, _snapTo, t)!;
    });
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final date = _dateAt(_index);
    final locale = Localizations.localeOf(context).toString();
    final readout = DateFormat.yMMMMd(locale).format(date);
    final capsule = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final muted = onSurface.withOpacity(0.28);

    return AnimatedBuilder(
      animation: _zoom,
      builder: (context, _) {
        final zoom = Curves.easeOutCubic.transform(_zoom.value);
        final readoutSize = lerpDouble(22, 26, zoom)!;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              readout,
              style: TextStyle(
                fontSize: readoutSize,
                fontWeight: FontWeight.w600,
                color: onSurface,
              ),
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final center = width / 2;
                final stripLeft = center - (_pos + 0.5) * _itemWidth;

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onHorizontalDragStart: (_) => _onDragStart(),
                  onHorizontalDragUpdate: (d) => _onDragUpdate(d.delta.dx),
                  onHorizontalDragEnd: (d) =>
                      _onDragEnd(d.primaryVelocity ?? 0),
                  onHorizontalDragCancel: () => _onDragEnd(0),
                  child: SizedBox(
                    width: width,
                    height: _rulerHeight,
                    child: Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.hardEdge,
                      children: [
                        Container(
                          width: 56,
                          height: _rulerHeight - 16,
                          decoration: BoxDecoration(
                            color: capsule,
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        Positioned(
                          left: stripLeft,
                          top: 0,
                          height: _rulerHeight,
                          width: _days * _itemWidth,
                          child: Row(
                            children: [
                              for (var i = 0; i < _days; i++)
                                SizedBox(
                                  width: _itemWidth,
                                  height: _rulerHeight,
                                  child: Center(
                                    child: Text(
                                      _labels[i],
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        height: 1,
                                        color: Color.lerp(
                                          muted,
                                          onSurface,
                                          (1 - (i - _pos).abs() / 2.8)
                                              .clamp(0.0, 1.0),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

// this code was written by WAVES