import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/l10n/supported_locales.dart';
import 'package:wave/main.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart';
import 'package:wave/pages/homepage/profile/settingapp/notifications.dart';
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/services/reminder_sync.dart';
import 'package:wave/services/wave_agent/wave_agent.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/storage/model/money_goal_model.dart';
import 'package:wave/storage/model/planner_model.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/storage/secure_ai.dart';
import 'package:wave/storage/secure_goals.dart';
import 'package:wave/storage/secure_money_goals.dart';
import 'package:wave/storage/secure_planner.dart';
import 'package:wave/storage/secure_statistics.dart';
import 'package:wave/storage/secure_wave_agent.dart';

const double kAiHorizontalMargin = 15.0;
const double kAiBottomCompactHeight = 68.0;
const double kAiBottomSettingsExtraHeight = 160.0;
const double kAiMessageFontSize = 18.0;
const double kAiInputLineHeight = 24.0;
const int kAiInputMaxLines = 5;
const double kAiEmptyTopHeight = 260.0;
const double kAiPanelGap = 10.0;

const Duration kReadingToThinkingDelay = Duration(milliseconds: 1200);

const Duration kOneShotFeedbackDuration = Duration(milliseconds: 1050);

const double kAiHeaderAvatarSize = 31.0;
const double kAiHeaderPadTop = 12.0;
const double kAiHeaderPadBottom = 8.0;
const double kAiPillPadLeft = 6.0;
const double kAiPillPadRight = 12.0;
const double kAiPillPadVertical = 5.0;
const double kAiPillBorder = 1.1;
const double kAiPillAvatarGap = 9.0;
const double kAiPillArrowGap = 4.0;
const double kAiPillArrowSize = 18.0;

const int kAgentNameMaxLength = 16;

const int kAiContextMessages = 40;

const String kAiTipMarker = '[[wave_tip]]';

double aiStartAvatarSize(Rect buttonRect) =>
    math.min(36.0, math.max(20.0, buttonRect.shortestSide - 8.0));

List<String> parseAiTips(String? raw) {
  if (raw == null) return const [];
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return const [];
  return trimmed
      .split(RegExp(r'\s*\|\|\|\s*'))
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList(growable: false);
}

String clampAgentName(String name) {
  final runes = name.runes;
  if (runes.length <= kAgentNameMaxLength) return name;
  return String.fromCharCodes(runes.take(kAgentNameMaxLength));
}

class ChatMessage {
  static int _counter = 0;

  final int uid = _counter++;
  final String text;
  final bool isUser;
  final DateTime? timestamp;

  final List<String> tips;

  ChatMessage({required this.text, required this.isUser, this.timestamp})
      : tips = const [];

  ChatMessage.tip(List<String> tips, {this.timestamp})
      : text = '',
        isUser = false,
        tips = List<String>.unmodifiable(tips);

  factory ChatMessage.fromStored(
    String text,
    bool isUser,
    DateTime timestamp,
  ) {
    if (!isUser && text.startsWith(kAiTipMarker)) {
      final tips = parseAiTips(text.substring(kAiTipMarker.length));
      if (tips.isNotEmpty) return ChatMessage.tip(tips, timestamp: timestamp);
    }
    return ChatMessage(text: text, isUser: isUser, timestamp: timestamp);
  }

  bool get isTip => tips.isNotEmpty;
  String get tipsRaw => tips.join('|||');
  String get storageText => isTip ? '$kAiTipMarker$tipsRaw' : text;
}

class WaveAgentSleepingBadge extends StatefulWidget {
  final Color agentColor;
  final String? agentName;
  final double size;
  final bool hasAlert;

  const WaveAgentSleepingBadge({
    super.key,
    this.agentColor = const Color(0xFF008CFF),
    this.agentName,
    this.size = 42,
    this.hasAlert = false,
  });

  @override
  State<WaveAgentSleepingBadge> createState() => _WaveAgentSleepingBadgeState();
}

class _WaveAgentSleepingBadgeState extends State<WaveAgentSleepingBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    if (widget.hasAlert) _pulse.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant WaveAgentSleepingBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.hasAlert && !_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    } else if (!widget.hasAlert && _pulse.isAnimating) {
      _pulse.stop();
      _pulse.value = 0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    return SizedBox(
      width: size,
      height: size,
      child: AnimatedBuilder(
        animation: _pulse,
        builder: (context, child) {
          final t = widget.hasAlert ? _pulse.value : 0.0;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              if (widget.hasAlert)
                Positioned.fill(
                  child: Transform.scale(
                    scale: 1.0 + 0.12 * t,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: widget.agentColor
                              .withValues(alpha: 0.45 * (1 - t * 0.4)),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              ClipOval(
                child: WaveAgent(
                  animation: widget.hasAlert
                      ? WaveAnimation.idle
                      : WaveAnimation.sleeping,
                  color: widget.agentColor,
                  size: size,
                ),
              ),
              if (widget.hasAlert)
                Positioned(
                  right: -1,
                  top: -1,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF3B30),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF3B30).withValues(alpha: 0.45),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class AiPanelsOverlay extends StatefulWidget {
  final Rect startTopRect;
  final Rect startBottomRect;
  final ValueNotifier<double> expandProgress;
  final VoidCallback onClose;
  final String? currentGoalId;

  final String? uiScreen;

  final String? seedTip;

  const AiPanelsOverlay({
    super.key,
    required this.startTopRect,
    required this.startBottomRect,
    required this.expandProgress,
    required this.onClose,
    this.currentGoalId,
    this.uiScreen,
    this.seedTip,
  });

  @override
  State<AiPanelsOverlay> createState() => _AiPanelsOverlayState();
}

enum _AiLayoutSlot { top, bottom, avatar }

class _StretchMetrics {
  double span = 260.0;
}

class _AiPanelsOverlayState extends State<AiPanelsOverlay>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _expand;
  late final Animation<double> _scrim;

  late final AnimationController _contentController;
  late final Animation<double> _topContent;
  late final Animation<double> _bottomContent;
  bool _contentStarted = false;
  bool _bodyMounted = false;

  late final AnimationController _settingsController;
  late final Animation<double> _settingsExpand;

  late final AnimationController _stretchController;
  final _StretchMetrics _stretchMetrics = _StretchMetrics();
  bool _isDraggingTop = false;

  WaveAnimation _agentAnim = WaveAnimation.wakingUp;
  Timer? _animTimer;

  final TextEditingController _inputController = TextEditingController();
  late final TextEditingController _agentNameController;
  final FocusNode _agentNameFocusNode = FocusNode();
  final FocusNode _chatInputFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  final List<ChatMessage> _messages = [];

  DateTime? _oldestLoaded;
  bool _hasMoreOlder = true;
  bool _loadingOlder = false;

  int? _latestTipUid;
  bool _pendingTipReveal = false;
  final GlobalKey _latestTipKey = GlobalKey();

  bool _isLoading = false;
  bool _isReading = false;

  late String _agentName;
  late Color _agentColor;
  bool _isEditingAgent = false;

  static const List<Color> _presetAgentColors = [
    Color(0xFF008CFF),
    Color(0xFF38BDF8),
    Color(0xFF06B6D4),
    Color(0xFF00C2A8),
    Color(0xFF10B981),
    Color(0xFF2E7D32),
    Color(0xFF84CC16),
    Color(0xFFFACC15),
    Color(0xFFFF8A00),
    Color(0xFFFF5722),
    Color(0xFFFF6B6B),
    Color(0xFFEC4899),
    Color(0xFF8B5CF6),
    Color(0xFF4F46E5),
  ];

  bool _closing = false;
  bool _historyReady = false;

  bool get _isRu => Localizations.localeOf(context).languageCode == 'ru';

  @override
  void initState() {
    super.initState();
    final initialProfile = SecureWaveAgentStorageService.notifier.value;
    _agentName = initialProfile.name;
    _agentColor = initialProfile.color;
    _agentNameController = TextEditingController(text: _agentName);
    SecureWaveAgentStorageService.notifier
        .addListener(_onAgentProfileNotifierChanged);

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 680),
      reverseDuration: const Duration(milliseconds: 460),
    );

    _contentController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
      reverseDuration: const Duration(milliseconds: 280),
    );

    _settingsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      reverseDuration: const Duration(milliseconds: 210),
    );

    _stretchController = AnimationController(
      vsync: this,
      value: 0.0,
      duration: const Duration(milliseconds: 320),
    );

    _settingsExpand = CurvedAnimation(
      parent: _settingsController,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    _expand = CurvedAnimation(
      parent: _controller,
      curve: const Cubic(0.22, 1.0, 0.36, 1.0),
      reverseCurve: const Cubic(0.4, 0.0, 0.2, 1.0),
    );

    _topContent = CurvedAnimation(
      parent: _contentController,
      curve: const Interval(0.0, 0.9, curve: Curves.easeOutCubic),
      reverseCurve: const Interval(0.05, 1.0, curve: Curves.easeInCubic),
    );

    _bottomContent = CurvedAnimation(
      parent: _contentController,
      curve: const Interval(0.08, 1.0, curve: Curves.easeOutCubic),
      reverseCurve: const Interval(0.0, 0.85, curve: Curves.easeInCubic),
    );

    _scrim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.78, curve: Curves.easeOut),
      reverseCurve: const Interval(0.2, 1.0, curve: Curves.easeIn),
    );

    _agentNameFocusNode.addListener(_onAgentNameFocusChanged);
    DataSyncService.isSyncing.addListener(_onSyncStateChanged);
    _scrollController.addListener(_onScroll);

    _expand.addListener(_syncExpandProgress);
    _controller.addListener(_onOpenTick);
    widget.expandProgress.value = 0;
    _controller.forward();

    _setAnim(
      WaveAnimation.wakingUp,
      thenIdleAfter: const Duration(milliseconds: 1100),
    );

    _loadPersistedData();
  }

  void _onOpenTick() {
    if (_closing || _contentStarted) return;
    if (_controller.status != AnimationStatus.forward &&
        _controller.status != AnimationStatus.completed) {
      return;
    }
    if (_controller.value < 0.38) return;
    _contentStarted = true;
    if (mounted) setState(() => _bodyMounted = true);
    _contentController.forward();
  }

  void _onAgentNameFocusChanged() {
    if (mounted) setState(() {});
  }

  void _onAgentProfileNotifierChanged() {
    if (!mounted || _closing || _isEditingAgent) return;
    final next = SecureWaveAgentStorageService.notifier.value;
    if (next.name == _agentName &&
        next.color.toARGB32() == _agentColor.toARGB32()) {
      return;
    }
    setState(() {
      _agentName = next.name;
      _agentColor = next.color;
      _agentNameController.text = _agentName;
    });
  }

  @override
  void didUpdateWidget(covariant AiPanelsOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.seedTip == widget.seedTip) return;
    unawaited(_appendSeedTipIfNew());
  }

  Future<void> _loadPersistedData() async {
    final profile = await SecureWaveAgentStorageService.getProfile();
    if (!mounted) return;

    if (!_isEditingAgent) {
      final changed = _agentName != profile.name ||
          _agentColor.toARGB32() != profile.color.toARGB32();
      if (changed) {
        setState(() {
          _agentName = profile.name;
          _agentColor = profile.color;
          _agentNameController.text = _agentName;
        });
      }
    }

    try {
      final stored = await SecureAiStorageService.getSingleChatMessages();
      if (!mounted) return;
      debugPrint('AI history: loaded ${stored.length} messages');
      final recent = stored
          .map((m) => ChatMessage.fromStored(m.text, m.isUser, m.timestamp))
          .toList();
      if (_messages.isEmpty) {
        _messages.addAll(recent);
        _oldestLoaded = recent.isEmpty ? null : recent.first.timestamp;
      }

      if (_messages.isEmpty) {
        await _pullOlderChunk();
        if (!mounted) return;
      }
    } catch (e, st) {
      debugPrint('AI history load error: $e\n$st');
      _hasMoreOlder = false;
    }

    setState(() {
      _historyReady = true;
    });
    unawaited(_appendSeedTipIfNew());
    final lastPull = _lastChatPull;
    if (lastPull == null ||
        DateTime.now().difference(lastPull) > const Duration(seconds: 20)) {
      _lastChatPull = DateTime.now();
      unawaited(DataSyncService.downloadAllDataFromServer());
    }
  }

  Future<bool> _pullOlderChunk() async {
    final page = await SecureAiStorageService.getSingleChatPage(
      before: _oldestLoaded ?? DateTime.now(),
    );
    if (!mounted) return false;
    _hasMoreOlder = page.hasMore;
    if (page.messages.isEmpty) return false;

    final chunk = page.messages
        .map((m) => ChatMessage.fromStored(m.text, m.isUser, m.timestamp))
        .toList();
    setState(() {
      _messages.insertAll(0, chunk);
      _oldestLoaded = chunk.first.timestamp;
    });
    return true;
  }

  void _onSyncStateChanged() {
    if (!DataSyncService.isSyncing.value) {
      unawaited(_refreshFromStorage());
    }
  }

  Future<void> _refreshFromStorage() async {
    if (!mounted || _closing || !_historyReady || _isLoading) return;
    final oldest = _oldestLoaded;
    final window = oldest == null
        ? SecureAiStorageService.defaultHistoryWindow
        : DateTime.now().difference(oldest) + const Duration(minutes: 1);
    final stored = await SecureAiStorageService.getSingleChatMessages(
      maxAge: window,
    );
    if (!mounted || _isLoading) return;

    String keyOf(DateTime t, bool isUser, String text) =>
        '${t.toUtc().toIso8601String()}|$isUser|$text';
    final known = <String>{
      for (final m in _messages)
        if (m.timestamp != null) keyOf(m.timestamp!, m.isUser, m.storageText),
    };
    final fresh = stored
        .where((m) => !known.contains(keyOf(m.timestamp, m.isUser, m.text)))
        .map((m) => ChatMessage.fromStored(m.text, m.isUser, m.timestamp))
        .toList();
    if (fresh.isEmpty) return;

    final epoch = DateTime.fromMillisecondsSinceEpoch(0);
    setState(() {
      _messages.addAll(fresh);
      _messages.sort(
        (a, b) => (a.timestamp ?? epoch).compareTo(b.timestamp ?? epoch),
      );
      _oldestLoaded ??= _messages.first.timestamp;
    });
    _scrollToBottom();
  }

  Future<void> _loadOlderMessages() async {
    if (!mounted || _closing || !_historyReady) return;
    if (_loadingOlder || !_hasMoreOlder) return;
    _loadingOlder = true;
    setState(() {});
    try {
      await Future.wait([
        _pullOlderChunk(),
        Future<void>.delayed(const Duration(milliseconds: 450)),
      ]);
    } catch (e, st) {
      debugPrint('AI older history error: $e\n$st');
      _hasMoreOlder = false;
    } finally {
      _loadingOlder = false;
      if (mounted) setState(() {});
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    if (pos.maxScrollExtent - pos.pixels < 140) {
      unawaited(_loadOlderMessages());
    }
  }

  void _onListMetrics(ScrollMetrics metrics) {
    if (metrics.maxScrollExtent < 120 && _hasMoreOlder && !_loadingOlder) {
      unawaited(_loadOlderMessages());
    }
    _tryRevealTip();
  }

  Future<void> _appendSeedTipIfNew() async {
    if (!mounted || _closing || !_historyReady) return;
    final tips = parseAiTips(widget.seedTip);
    if (tips.isEmpty) return;
    final raw = tips.join('|||');
    if (_messages.any((m) => m.isTip && m.tipsRaw == raw)) return;

    final tipTimestamp = DateTime.now();
    final tipMessage = ChatMessage.tip(tips, timestamp: tipTimestamp);
    setState(() {
      _messages.add(tipMessage);
      _latestTipUid = tipMessage.uid;
      _pendingTipReveal = true;
    });
    _tryRevealTip();

    try {
      await SecureAiStorageService.appendSingleChatMessage(
        text: tipMessage.storageText,
        isUser: false,
        timestamp: tipTimestamp,
      );
    } catch (e, st) {
      debugPrint('AI tip save error: $e\n$st');
    }
  }

  void _tryRevealTip() {
    if (!_pendingTipReveal) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_pendingTipReveal || !_scrollController.hasClients) {
        return;
      }
      final tipContext = _latestTipKey.currentContext;
      final box = tipContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) return;
      _pendingTipReveal = false;
      final pos = _scrollController.position;
      final overflow = box.size.height + 30.0 - pos.viewportDimension;
      if (overflow > 0) {
        _scrollController.jumpTo(overflow.clamp(0.0, pos.maxScrollExtent));
      }
    });
  }

  List<ChatMessage> _contextMessages() {
    final plain = _messages.where((m) => !m.isTip).toList();
    if (plain.length <= kAiContextMessages) return plain;
    return plain.sublist(plain.length - kAiContextMessages);
  }

  void _selectAgentColor(Color color) {
    HapticFeedback.selectionClick();
    setState(() {
      _agentColor = color;
    });
  }

  void _confirmAgentSettings() {
    if (!mounted || _closing) return;
    final trimmed = clampAgentName(_agentNameController.text.trim());
    final nameToSave = trimmed.isEmpty ? 'Wave Agent' : trimmed;
    final colorToSave = _agentColor;

    HapticFeedback.lightImpact();
    _agentNameFocusNode.unfocus();
    setState(() {
      _agentName = nameToSave;
      _agentNameController.value = TextEditingValue(
        text: nameToSave,
        selection: TextSelection.collapsed(offset: nameToSave.length),
      );
      _isEditingAgent = false;
    });
    _settingsController.reverse();

    unawaited(() async {
      await SecureWaveAgentStorageService.saveProfile(
        name: nameToSave,
        color: colorToSave,
      );
      await DataSyncService.uploadWaveAgentSettings();
    }());
  }

  void _toggleAgentSettings([bool? open]) {
    if (!mounted || _closing) return;
    final nextState = open ?? !_isEditingAgent;
    if (_isEditingAgent == nextState) return;

    HapticFeedback.selectionClick();

    if (nextState) {
      _chatInputFocusNode.unfocus();
      setState(() {
        _isEditingAgent = true;
        final editableName = clampAgentName(_agentName);
        _agentNameController.value = TextEditingValue(
          text: editableName,
          selection: TextSelection.collapsed(offset: editableName.length),
        );
      });
      _settingsController.forward();
    } else {
      final saved = SecureWaveAgentStorageService.notifier.value;
      _agentNameFocusNode.unfocus();
      setState(() {
        _isEditingAgent = false;
        _agentName = saved.name;
        _agentColor = saved.color;
        _agentNameController.text = saved.name;
      });
      _settingsController.reverse();
    }
  }

  void _handleTopDragStart(DragStartDetails details) {
    if (_expand.value < 0.75 || _closing) return;
    _stretchController.stop();
    setState(() => _isDraggingTop = true);
  }

  void _handleTopDragUpdate(DragUpdateDetails details) {
    if (_expand.value < 0.75 || _closing) return;
    final span = _stretchMetrics.span;
    if (span <= 8.0) return;
    final delta = details.primaryDelta ?? 0.0;
    _stretchController.value =
        (_stretchController.value + delta / span).clamp(0.0, 1.0);
  }

  void _handleTopDragEnd(DragEndDetails details) {
    if (!_isDraggingTop && _expand.value < 0.75) return;
    if (mounted) {
      setState(() => _isDraggingTop = false);
    }
    final velocity = details.primaryVelocity ?? 0.0;
    final double target;
    if (velocity > 260) {
      target = 1.0;
    } else if (velocity < -260) {
      target = 0.0;
    } else {
      target = _stretchController.value >= 0.42 ? 1.0 : 0.0;
    }
    HapticFeedback.selectionClick();
    _stretchController.animateTo(
      target,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  void _toggleTopStretch() {
    if (_closing || _expand.value < 0.75) return;
    final target = _stretchController.value > 0.5 ? 0.0 : 1.0;
    HapticFeedback.selectionClick();
    _stretchController.animateTo(
      target,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  void _setAnim(WaveAnimation anim, {Duration? thenIdleAfter}) {
    if (!mounted) return;
    _animTimer?.cancel();
    _animTimer = null;
    if (_closing && anim != WaveAnimation.fallingAsleep) return;

    setState(() {
      _agentAnim = anim;
    });

    if (thenIdleAfter != null) {
      _animTimer = Timer(thenIdleAfter, () {
        if (!mounted || _closing || _isLoading) return;
        setState(() {
          _agentAnim = WaveAnimation.idle;
        });
      });
    }
  }

  void _startReadingThenThinking() {
    if (!mounted || _closing) return;
    _animTimer?.cancel();
    _animTimer = null;

    setState(() {
      _isReading = true;
      _agentAnim = WaveAnimation.reading;
    });

    _animTimer = Timer(kReadingToThinkingDelay, () {
      if (!mounted || _closing || !_isLoading) return;
      setState(() {
        _isReading = false;
        _agentAnim = WaveAnimation.thinking;
      });
    });
  }

  void _syncExpandProgress() {
    widget.expandProgress.value = _expand.value;
  }

  @override
  void dispose() {
    _animTimer?.cancel();
    _animTimer = null;
    SecureWaveAgentStorageService.notifier
        .removeListener(_onAgentProfileNotifierChanged);
    _expand.removeListener(_syncExpandProgress);
    _controller.removeListener(_onOpenTick);
    _agentNameFocusNode.removeListener(_onAgentNameFocusChanged);
    DataSyncService.isSyncing.removeListener(_onSyncStateChanged);
    _scrollController.removeListener(_onScroll);
    _controller.dispose();
    _contentController.dispose();
    _settingsController.dispose();
    _stretchController.dispose();
    _inputController.dispose();
    _agentNameController.dispose();
    _agentNameFocusNode.dispose();
    _chatInputFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String _screenHintEn(String screen, String? goalId) {
    final goalBit = (goalId != null && goalId.isNotEmpty)
        ? ' Open goal id=$goalId — treat “this goal” as that one.'
        : '';
    switch (screen) {
      case 'goal':
        return 'User is on a regular goal screen.$goalBit '
            'All tools (goals, money, planner, stats) remain available.';
      case 'money_goal':
        return 'User is on a money goal screen.$goalBit '
            'All tools remain available.';
      case 'planner':
        return 'User is on the planner (daily) screen. All tools available.';
      case 'statistics':
        return 'User is on the statistics screen. All tools available.';
      case 'profile':
        return 'User is on the profile screen. All tools available.';
      case 'goals':
      default:
        return 'User is on the home goals list. All tools available.';
    }
  }

  static const _languageLockInstruction =
      'LANGUAGE LOCK (mandatory): Reply in the exact same language as the user\'s '
      'LATEST message. Mirror that language only — do not follow the app UI locale, '
      'older chat turns, tool names, or context field languages.';

  String _dayNameEn(int dayOfWeek) {
    const names = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    if (dayOfWeek < 1 || dayOfWeek > 7) return '-';
    return names[dayOfWeek - 1];
  }

  String _periodOfDayEn(int hour) {
    if (hour >= 6 && hour < 12) return 'morning';
    if (hour >= 12 && hour < 18) return 'afternoon';
    if (hour >= 18 && hour < 23) return 'evening';
    return 'night';
  }

  Future<void> _close() async {
    if (_closing) return;
    _closing = true;
    _animTimer?.cancel();
    _animTimer = null;
    FocusManager.instance.primaryFocus?.unfocus();

    if (mounted) {
      setState(() {
        _isReading = false;
        _isEditingAgent = false;
        _agentAnim = WaveAnimation.fallingAsleep;
      });
    }

    final hiding = <Future<void>>[
      if (_contentController.value > 0) _contentController.reverse(),
      if (_settingsController.value > 0) _settingsController.reverse(),
    ];
    await Future<void>.delayed(const Duration(milliseconds: 140));
    if (!mounted) return;
    await Future.wait([
      ...hiding,
      _controller.reverse(),
    ]);
    if (!mounted) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    widget.expandProgress.value = 0;
    widget.onClose();
  }

  void _copyToClipboard(String text) {
    HapticFeedback.selectionClick();
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).skop),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _scrollToBottom({bool force = false}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      final pos = _scrollController.position;
      if (force || pos.pixels <= 140) {
        _scrollController.animateTo(
          0.0,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  void _askAboutTip(String tip) {
    if (_isLoading) return;
    HapticFeedback.lightImpact();
    _sendMessage(overrideText: S.of(context).askAboutTip(tip));
  }

  Future<void> _sendMessage({String? overrideText}) async {
    final text = (overrideText ?? _inputController.text).trim();
    if (text.isEmpty || _isLoading || !_historyReady) return;

    FocusScope.of(context).unfocus();
    if (overrideText == null) {
      _inputController.clear();
    }
    if (_isEditingAgent) {
      _toggleAgentSettings(false);
    }

    final userTimestamp = DateTime.now();
    if (mounted) {
      setState(() {
        _messages.add(
          ChatMessage(text: text, isUser: true, timestamp: userTimestamp),
        );
        _isLoading = true;
        _isReading = true;
      });
      _startReadingThenThinking();
      _scrollToBottom(force: true);
    }

    await SecureAiStorageService.appendSingleChatMessage(
      text: text,
      isUser: true,
      timestamp: userTimestamp,
    );
    unawaited(DataSyncService.sendAllDataToServer());

    try {
      final existingGoals = await SecureGoalsStorageService.getGoals();
      final goalsJson = existingGoals.map((g) => g.toJson()).toList();

      final existingMoneyGoals = await SecureMoneyGoalsStorageService.getGoals();
      final moneyGoalsJson = existingMoneyGoals.map((g) => g.toJson()).toList();

      List<Map<String, dynamic>> tasksJson = [];
      if (widget.currentGoalId != null) {
        final currentTasks =
            await SecureGoalsStorageService.getGoalTasks(widget.currentGoalId!);
        tasksJson = currentTasks.map((t) => t.toJson()).toList();
      } else {
        for (final goal in existingGoals) {
          final gTasks = await SecureGoalsStorageService.getGoalTasks(goal.id);
          tasksJson.addAll(gTasks.map((t) => t.toJson()));
        }
      }

      final plannerTasks = await SecurePlannerStorageService.getTasks();
      final plannerTasksJson = plannerTasks.map((t) => t.toJson()).toList();
      final stats = await SecureStatisticsStorageService.getStats();

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final periodStart = today.subtract(Duration(days: today.weekday - 1));
      final periodEnd = periodStart.add(
        const Duration(days: 6, hours: 23, minutes: 59, seconds: 59),
      );

      final List<TaskModel> allGoalTasks = [];
      for (final goal in existingGoals) {
        final tasks = await SecureGoalsStorageService.getGoalTasks(goal.id);
        allGoalTasks.addAll(tasks);
      }

      if (!mounted) return;

      int completedCount = 0;
      int totalCount = 0;
      final Map<DateTime, int> periodActivityCount = {};
      final Map<String, int> periodOfDayCount = {
        'morning': 0,
        'afternoon': 0,
        'evening': 0,
        'night': 0,
      };

      for (final task in plannerTasks) {
        final taskDate = DateTime(task.date.year, task.date.month, task.date.day);
        if (!taskDate.isBefore(periodStart) && !taskDate.isAfter(periodEnd)) {
          totalCount++;
          if (task.completed) {
            completedCount++;
            periodActivityCount[taskDate] =
                (periodActivityCount[taskDate] ?? 0) + 1;
            final period = _periodOfDayEn(task.time.hour);
            periodOfDayCount[period] = (periodOfDayCount[period] ?? 0) + 1;
          }
        }
      }

      for (final task in allGoalTasks) {
        if (task.reminderTime != null) {
          final taskDate = DateTime(
            task.reminderTime!.year,
            task.reminderTime!.month,
            task.reminderTime!.day,
          );
          if (!taskDate.isBefore(periodStart) && !taskDate.isAfter(periodEnd)) {
            totalCount++;
            if (task.isCompleted) {
              completedCount++;
              periodActivityCount[taskDate] =
                  (periodActivityCount[taskDate] ?? 0) + 1;
              final period = _periodOfDayEn(task.reminderTime!.hour);
              periodOfDayCount[period] = (periodOfDayCount[period] ?? 0) + 1;
            }
          }
        }
      }

      final int productivityPercent =
          totalCount > 0 ? ((completedCount / totalCount) * 100).round() : 0;

      int maxCount = 0;
      DateTime? bestDate;
      periodActivityCount.forEach((date, count) {
        if (count > maxCount) {
          maxCount = count;
          bestDate = date;
        }
      });

      final String mostProductiveDay = (maxCount > 0 && bestDate != null)
          ? _dayNameEn(bestDate!.weekday)
          : '-';

      int maxPeriodCount = 0;
      String peakActivityPeriod = '-';
      periodOfDayCount.forEach((period, count) {
        if (count > maxPeriodCount) {
          maxPeriodCount = count;
          peakActivityPeriod = period;
        }
      });

      final screen = widget.uiScreen ?? 'goals';
      final whereAmI = _screenHintEn(screen, widget.currentGoalId);

      final apiMessages = <Map<String, String>>[
        {'role': 'system', 'content': whereAmI},
        {
          'role': 'system',
          'content':
              'App UI languages for set_app_language (ISO codes only): '
              '${WaveLocales.codesCsv}. '
              'Map user requests like “Kazakh/Japanese/Spanish” to these codes.',
        },
      ];
      final history = _contextMessages();
      for (var i = 0; i < history.length; i++) {
        final m = history[i];
        final isLastUser = m.isUser && i == history.length - 1;
        apiMessages.add({
          'role': m.isUser ? 'user' : 'assistant',
          'content': isLastUser
              ? '${m.text}\n\n[$_languageLockInstruction]'
              : m.text,
        });
      }
      apiMessages.add({
        'role': 'system',
        'content': _languageLockInstruction,
      });

      final response = await Supabase.instance.client.functions.invoke(
        'clever-endpoint',
        body: {
          'messages': apiMessages,
          'goals': goalsJson,
          'moneyGoals': moneyGoalsJson,
          'currentGoalId': widget.currentGoalId,
          'uiScreen': screen,
          'tasks': tasksJson,
          'plannerTasks': plannerTasksJson,
          'agentName': _displayAgentName(),
          'userStats': {
            'streakDays': stats.streakDays,
            'lastCompletedDay': stats.lastCompletedDay?.toIso8601String(),
            'completedTasks': completedCount,
            'totalTasks': totalCount,
            'productivityPercent': productivityPercent,
            'mostProductiveDay': mostProductiveDay,
            'peakActivityPeriod': peakActivityPeriod,
          },
        },
      );

      final data = response.data as Map<String, dynamic>? ?? {};
      if (data['error'] != null) {
        throw Exception(data['error'].toString());
      }

      List<dynamic> actionsList = [];
      if (data['actions'] != null) {
        actionsList = data['actions'] as List<dynamic>;
      } else if (data['action'] != null) {
        actionsList = [
          {'action': data['action'], 'args': data['args']},
        ];
      }

      await _processActions(
        actionsList: actionsList,
        existingGoals: existingGoals,
        existingMoneyGoals: existingMoneyGoals,
      );

      String reply = (data['response'] as String?)?.trim() ?? '';
      if (reply.isEmpty) {
        reply = '✨';
      }

      final replyTimestamp = DateTime.now();
      await SecureAiStorageService.appendSingleChatMessage(
        text: reply,
        isUser: false,
        timestamp: replyTimestamp,
      );
      unawaited(DataSyncService.sendAllDataToServer());

      if (mounted) {
        setState(() {
          _messages.add(
            ChatMessage(text: reply, isUser: false, timestamp: replyTimestamp),
          );
          _isLoading = false;
          _isReading = false;
        });
        _setAnim(
          WaveAnimation.happyAnswer,
          thenIdleAfter: kOneShotFeedbackDuration,
        );
        _scrollToBottom();
      }
    } catch (e, st) {
      debugPrint('AI error: $e\n$st');
      if (mounted) {
        final errText = S.of(context).err;
        final errTimestamp = DateTime.now();
        await SecureAiStorageService.appendSingleChatMessage(
          text: errText,
          isUser: false,
          timestamp: errTimestamp,
        );
        unawaited(DataSyncService.sendAllDataToServer());

        if (!mounted) return;
        setState(() {
          _messages.add(
            ChatMessage(text: errText, isUser: false, timestamp: errTimestamp),
          );
          _isLoading = false;
          _isReading = false;
        });
        _setAnim(
          WaveAnimation.error,
          thenIdleAfter: kOneShotFeedbackDuration,
        );
        _scrollToBottom();
      }
    }
  }

  Future<void> _processActions({
    required List<dynamic> actionsList,
    required List<GoalModel> existingGoals,
    required List<MoneyGoalModel> existingMoneyGoals,
  }) async {
    for (int i = 0; i < actionsList.length; i++) {
      final item = actionsList[i];
      if (item is! Map) continue;
      final String action = item['action']?.toString() ?? '';
      final args = item['args'];
      if (args is! Map) continue;

      if (action == 'create_goal') {
        final newGoal = GoalModel(
          name: args['name']?.toString() ?? '🎯',
          emoji: args['emoji']?.toString() ?? '🎯',
          date: args['date']?.toString() ?? '',
          progress: 0.0,
        );
        await SecureGoalsStorageService.saveGoal(newGoal);
        await DataSyncService.uploadSingleRegularGoal(newGoal);
      }

      if (action == 'pin_goal') {
        final String goalId = args['goalId']?.toString() ?? '';
        final bool pinState = args['pinState'] == true;
        final targetGoal = existingGoals.firstWhere(
          (g) => g.id == goalId,
          orElse: () => GoalModel(name: '', emoji: '', date: '', progress: 0),
        );
        if (targetGoal.id.isNotEmpty) {
          final updatedGoal = targetGoal.copyWith(pinned: pinState);
          await SecureGoalsStorageService.updateGoal(updatedGoal);
          await DataSyncService.uploadSingleRegularGoal(updatedGoal);
        }
      }

      if (action == 'delete_goal') {
        final String goalId = args['goalId']?.toString() ?? '';
        if (goalId.isNotEmpty) {
          try {
            final goalTasks = await SecureGoalsStorageService.getGoalTasks(goalId);
            await cancelTaskReminders(goalTasks.map((t) => t.id));
          } catch (_) {}
          await SecureGoalsStorageService.deleteGoal(goalId);
          await DataSyncService.sendAllDataToServer();
        }
      }

      if (action == 'edit_goal') {
        final String goalId = args['goalId']?.toString() ?? '';
        final targetGoal = existingGoals.firstWhere(
          (g) => g.id == goalId,
          orElse: () => GoalModel(name: '', emoji: '', date: '', progress: 0),
        );
        if (targetGoal.id.isNotEmpty) {
          final updatedGoal = targetGoal.copyWith(
            name: args['name']?.toString() ?? targetGoal.name,
            emoji: args['emoji']?.toString() ?? targetGoal.emoji,
            date: args['date']?.toString() ?? targetGoal.date,
            progress: (args['progress'] as num?)?.toDouble() ?? targetGoal.progress,
          );
          await SecureGoalsStorageService.updateGoal(updatedGoal);
          await DataSyncService.uploadSingleRegularGoal(updatedGoal);
        }
      }

      if (action == 'create_money_goal') {
        final targetAmt = (args['targetAmount'] as num?)?.toDouble() ?? 0.0;
        final currentAmt = (args['currentAmount'] as num?)?.toDouble() ?? 0.0;
        final double calcProgress =
            targetAmt > 0 ? (currentAmt / targetAmt).clamp(0.0, 1.0) : 0.0;

        final newMoneyGoal = MoneyGoalModel(
          targetAmount: targetAmt,
          currentAmount: currentAmt,
          currency: args['currency']?.toString() ?? '₽',
          targetDate: args['targetDate']?.toString() ?? '',
          progress: calcProgress,
        );
        await SecureMoneyGoalsStorageService.saveGoal(newMoneyGoal);
        await DataSyncService.sendAllDataToServer();
      }

      if (action == 'edit_money_goal') {
        final String goalId = args['goalId']?.toString() ?? '';
        final target = existingMoneyGoals.firstWhere(
          (g) => g.id == goalId,
          orElse: () => MoneyGoalModel(
            targetAmount: 0,
            currentAmount: 0,
            currency: '',
            targetDate: '',
          ),
        );
        if (target.id.isNotEmpty) {
          final updatedTargetAmt =
              (args['targetAmount'] as num?)?.toDouble() ?? target.targetAmount;
          final updatedCurrentAmt =
              (args['currentAmount'] as num?)?.toDouble() ?? target.currentAmount;
          final double calcProgress = updatedTargetAmt > 0
              ? (updatedCurrentAmt / updatedTargetAmt).clamp(0.0, 1.0)
              : 0.0;

          final updated = target.copyWith(
            targetAmount: updatedTargetAmt,
            currentAmount: updatedCurrentAmt,
            currency: args['currency']?.toString() ?? target.currency,
            targetDate: args['targetDate']?.toString() ?? target.targetDate,
            progress: (args['progress'] as num?)?.toDouble() ?? calcProgress,
            pinned: args['pinned'] is bool
                ? args['pinned'] as bool
                : target.pinned,
          );
          await SecureMoneyGoalsStorageService.updateGoal(updated);
          await DataSyncService.sendAllDataToServer();
        }
      }

      if (action == 'delete_money_goal') {
        final String goalId = args['goalId']?.toString() ?? '';
        if (goalId.isNotEmpty) {
          await SecureMoneyGoalsStorageService.deleteGoal(goalId);
          await DataSyncService.sendAllDataToServer();
        }
      }

      if (action == 'create_task' ||
          action == 'edit_task' ||
          action == 'toggle_task_completion' ||
          action == 'delete_task') {
        String? targetGoalId =
            args['goalId']?.toString() ?? widget.currentGoalId;
        final String taskId = args['taskId']?.toString() ?? '';

        if ((targetGoalId == null || targetGoalId.isEmpty) && taskId.isNotEmpty) {
          for (final goal in existingGoals) {
            final gTasks = await SecureGoalsStorageService.getGoalTasks(goal.id);
            if (gTasks.any((t) => t.id == taskId)) {
              targetGoalId = goal.id;
              break;
            }
          }
        }

        if (action == 'create_task' &&
            targetGoalId != null &&
            targetGoalId.isNotEmpty) {
          Importance? importance;
          if (args['importance'] == 'high') importance = Importance.high;
          if (args['importance'] == 'medium') importance = Importance.medium;
          if (args['importance'] == 'low') importance = Importance.low;

          DateTime? reminderTime;
          final rawReminder = args['reminderTime']?.toString() ?? '';
          if (rawReminder.isNotEmpty) {
            reminderTime = DateTime.tryParse(rawReminder);
          }

          if (reminderTime == null &&
              (args['time'] != null || args['date'] != null)) {
            final now = DateTime.now();
            int year = now.year;
            int month = now.month;
            int day = now.day;
            int hour = 12;
            int minute = 0;

            final rawDate = args['date']?.toString() ?? '';
            if (rawDate.isNotEmpty) {
              final dateParts = rawDate.split('.');
              if (dateParts.length == 3) {
                day = int.tryParse(dateParts[0]) ?? day;
                month = int.tryParse(dateParts[1]) ?? month;
                year = int.tryParse(dateParts[2]) ?? year;
              }
            }

            final rawTime = args['time']?.toString() ?? '';
            if (rawTime.isNotEmpty) {
              final timeParts = rawTime.split(':');
              if (timeParts.length == 2) {
                hour = int.tryParse(timeParts[0]) ?? hour;
                minute = int.tryParse(timeParts[1]) ?? minute;
              }
            }

            reminderTime = DateTime(year, month, day, hour, minute);
          }

          final newTask = TaskModel(
            title: args['title']?.toString() ?? '✅',
            reminderTime: reminderTime,
            importance: importance,
            goalId: targetGoalId,
          );

          await SecureGoalsStorageService.saveGoalTask(targetGoalId, newTask);
          if (reminderTime != null) {
            await TaskNotificationService.scheduleTaskReminder(
              taskId: newTask.id,
              taskTitle: newTask.title,
              reminderTime: reminderTime,
            );
          }
          await DataSyncService.sendAllDataToServer();
        }

        if (action == 'edit_task' &&
            targetGoalId != null &&
            targetGoalId.isNotEmpty &&
            taskId.isNotEmpty) {
          final tasks = await SecureGoalsStorageService.getGoalTasks(targetGoalId);
          final targetTask = tasks.firstWhere(
            (t) => t.id == taskId,
            orElse: () => TaskModel(title: ''),
          );

          if (targetTask.id.isNotEmpty) {
            Importance? importance = targetTask.importance;
            if (args['importance'] == 'high') importance = Importance.high;
            if (args['importance'] == 'medium') importance = Importance.medium;
            if (args['importance'] == 'low') importance = Importance.low;

            DateTime? reminderTime = targetTask.reminderTime;
            final rawReminder = args['reminderTime']?.toString() ?? '';
            if (rawReminder.isNotEmpty) {
              reminderTime = DateTime.tryParse(rawReminder);
            }

            final updatedTask = targetTask.copyWith(
              title: args['title']?.toString() ?? targetTask.title,
              importance: importance,
              reminderTime: reminderTime,
            );

            await SecureGoalsStorageService.updateGoalTask(
              targetGoalId,
              updatedTask,
            );
            if (!updatedTask.isCompleted && updatedTask.reminderTime != null) {
              await TaskNotificationService.scheduleTaskReminder(
                taskId: updatedTask.id,
                taskTitle: updatedTask.title,
                reminderTime: updatedTask.reminderTime!,
              );
            } else {
              await TaskNotificationService.cancelTaskReminder(updatedTask.id);
            }
            await DataSyncService.sendAllDataToServer();
          }
        }

        if (action == 'toggle_task_completion' &&
            targetGoalId != null &&
            targetGoalId.isNotEmpty &&
            taskId.isNotEmpty) {
          final bool isCompleted = args['isCompleted'] != false;
          final tasks = await SecureGoalsStorageService.getGoalTasks(targetGoalId);
          final targetTask = tasks.firstWhere(
            (t) => t.id == taskId,
            orElse: () => TaskModel(title: ''),
          );

          if (targetTask.id.isNotEmpty) {
            final updatedTask = targetTask.copyWith(isCompleted: isCompleted);
            if (isCompleted) {
              await TaskNotificationService.cancelTaskReminder(taskId);
            } else if (updatedTask.reminderTime != null) {
              await TaskNotificationService.scheduleTaskReminder(
                taskId: updatedTask.id,
                taskTitle: updatedTask.title,
                reminderTime: updatedTask.reminderTime!,
              );
            }
            await SecureGoalsStorageService.updateGoalTask(
              targetGoalId,
              updatedTask,
            );
            await DataSyncService.sendAllDataToServer();
          }
        }

        if (action == 'delete_task' &&
            targetGoalId != null &&
            targetGoalId.isNotEmpty &&
            taskId.isNotEmpty) {
          await TaskNotificationService.cancelTaskReminder(taskId);
          await SecureGoalsStorageService.deleteGoalTask(targetGoalId, taskId);
          await DataSyncService.sendAllDataToServer();
        }
      }

      if (action == 'create_planner_task') {
        Importance? importance;
        if (args['importance'] == 'high') importance = Importance.high;
        if (args['importance'] == 'medium') importance = Importance.medium;
        if (args['importance'] == 'low') importance = Importance.low;

        DateTime parsedDate = DateTime.now();
        final rawDate = args['date']?.toString() ?? '';
        if (rawDate.isNotEmpty) {
          final parts = rawDate.split('.');
          if (parts.length == 3) {
            parsedDate = DateTime(
              int.tryParse(parts[2]) ?? parsedDate.year,
              int.tryParse(parts[1]) ?? parsedDate.month,
              int.tryParse(parts[0]) ?? parsedDate.day,
            );
          }
        }

        TimeOfDay parsedTime = const TimeOfDay(hour: 12, minute: 0);
        final rawTime = args['time']?.toString() ?? '';
        if (rawTime.isNotEmpty) {
          final parts = rawTime.split(':');
          if (parts.length == 2) {
            parsedTime = TimeOfDay(
              hour: int.tryParse(parts[0]) ?? 12,
              minute: int.tryParse(parts[1]) ?? 0,
            );
          }
        }

        final newPlannerTask = PlannerTask(
          id: '${DateTime.now().millisecondsSinceEpoch}_$i',
          title: args['title']?.toString() ?? '📌',
          date: parsedDate,
          time: parsedTime,
          importance: importance,
          completed: false,
        );

        await SecurePlannerStorageService.saveTask(newPlannerTask);
        await TaskNotificationService.scheduleTaskReminder(
          taskId: newPlannerTask.id,
          taskTitle: newPlannerTask.title,
          reminderTime: DateTime(
            newPlannerTask.date.year,
            newPlannerTask.date.month,
            newPlannerTask.date.day,
            newPlannerTask.time.hour,
            newPlannerTask.time.minute,
          ),
        );
        await DataSyncService.sendAllDataToServer();
      }

      if (action == 'edit_planner_task') {
        final String taskId = args['taskId']?.toString() ?? '';
        final currentPlannerTasks = await SecurePlannerStorageService.getTasks();
        final targetTask = currentPlannerTasks.firstWhere(
          (t) => t.id == taskId,
          orElse: () => PlannerTask(
            id: '',
            title: '',
            date: DateTime.now(),
            time: const TimeOfDay(hour: 0, minute: 0),
          ),
        );

        if (targetTask.id.isNotEmpty) {
          Importance? importance = targetTask.importance;
          if (args['importance'] == 'high') importance = Importance.high;
          if (args['importance'] == 'medium') importance = Importance.medium;
          if (args['importance'] == 'low') importance = Importance.low;

          DateTime parsedDate = targetTask.date;
          final rawDate = args['date']?.toString() ?? '';
          if (rawDate.isNotEmpty) {
            final parts = rawDate.split('.');
            if (parts.length == 3) {
              parsedDate = DateTime(
                int.tryParse(parts[2]) ?? parsedDate.year,
                int.tryParse(parts[1]) ?? parsedDate.month,
                int.tryParse(parts[0]) ?? parsedDate.day,
              );
            }
          }

          TimeOfDay parsedTime = targetTask.time;
          final rawTime = args['time']?.toString() ?? '';
          if (rawTime.isNotEmpty) {
            final parts = rawTime.split(':');
            if (parts.length == 2) {
              parsedTime = TimeOfDay(
                hour: int.tryParse(parts[0]) ?? parsedTime.hour,
                minute: int.tryParse(parts[1]) ?? parsedTime.minute,
              );
            }
          }

          final updatedTask = targetTask.copyWith(
            title: args['title']?.toString() ?? targetTask.title,
            date: parsedDate,
            time: parsedTime,
            importance: importance,
          );

          await SecurePlannerStorageService.updateTask(updatedTask);
          if (!updatedTask.completed) {
            await TaskNotificationService.scheduleTaskReminder(
              taskId: updatedTask.id,
              taskTitle: updatedTask.title,
              reminderTime: DateTime(
                updatedTask.date.year,
                updatedTask.date.month,
                updatedTask.date.day,
                updatedTask.time.hour,
                updatedTask.time.minute,
              ),
            );
          }
          await DataSyncService.sendAllDataToServer();
        }
      }

      if (action == 'duplicate_planner_task') {
        final String taskId = args['taskId']?.toString() ?? '';
        final currentPlannerTasks = await SecurePlannerStorageService.getTasks();
        final targetTask = currentPlannerTasks.firstWhere(
          (t) => t.id == taskId,
          orElse: () => PlannerTask(
            id: '',
            title: '',
            date: DateTime.now(),
            time: const TimeOfDay(hour: 0, minute: 0),
          ),
        );

        if (targetTask.id.isNotEmpty) {
          DateTime targetDate = targetTask.date.add(const Duration(days: 1));
          final rawTargetDate = args['targetDate']?.toString() ?? '';
          if (rawTargetDate.isNotEmpty) {
            final parts = rawTargetDate.split('.');
            if (parts.length == 3) {
              targetDate = DateTime(
                int.tryParse(parts[2]) ?? targetDate.year,
                int.tryParse(parts[1]) ?? targetDate.month,
                int.tryParse(parts[0]) ?? targetDate.day,
              );
            }
          }

          final duplicatedTask = PlannerTask(
            id: '${DateTime.now().millisecondsSinceEpoch}_$i',
            title: targetTask.title,
            date: targetDate,
            time: targetTask.time,
            importance: targetTask.importance,
            completed: false,
          );

          await SecurePlannerStorageService.saveTask(duplicatedTask);
          await TaskNotificationService.scheduleTaskReminder(
            taskId: duplicatedTask.id,
            taskTitle: duplicatedTask.title,
            reminderTime: DateTime(
              duplicatedTask.date.year,
              duplicatedTask.date.month,
              duplicatedTask.date.day,
              duplicatedTask.time.hour,
              duplicatedTask.time.minute,
            ),
          );
          await DataSyncService.sendAllDataToServer();
        }
      }

      if (action == 'toggle_planner_task_completion') {
        final String taskId = args['taskId']?.toString() ?? '';
        final bool isCompleted = args['completed'] != false;
        final currentPlannerTasks = await SecurePlannerStorageService.getTasks();
        final targetTask = currentPlannerTasks.firstWhere(
          (t) => t.id == taskId,
          orElse: () => PlannerTask(
            id: '',
            title: '',
            date: DateTime.now(),
            time: const TimeOfDay(hour: 0, minute: 0),
          ),
        );

        if (targetTask.id.isNotEmpty) {
          final updatedTask = targetTask.copyWith(completed: isCompleted);
          if (isCompleted) {
            await TaskNotificationService.cancelTaskReminder(taskId);
          } else {
            await TaskNotificationService.scheduleTaskReminder(
              taskId: updatedTask.id,
              taskTitle: updatedTask.title,
              reminderTime: DateTime(
                updatedTask.date.year,
                updatedTask.date.month,
                updatedTask.date.day,
                updatedTask.time.hour,
                updatedTask.time.minute,
              ),
            );
          }
          await SecurePlannerStorageService.updateTask(updatedTask);
          await DataSyncService.sendAllDataToServer();
        }
      }

      if (action == 'delete_planner_task') {
        final String taskId = args['taskId']?.toString() ?? '';
        if (taskId.isNotEmpty) {
          await TaskNotificationService.cancelTaskReminder(taskId);
          await SecurePlannerStorageService.deleteTask(taskId);
          await DataSyncService.sendAllDataToServer();
        }
      }

      if (action == 'set_app_theme') {
        final String theme = args['theme']?.toString() ?? 'system';
        ThemeMode mode = ThemeMode.system;
        if (theme == 'light') mode = ThemeMode.light;
        if (theme == 'dark') mode = ThemeMode.dark;

        themeNotifier.value = mode;
        await SecureStorageService.saveTheme(theme);
      }

      if (action == 'set_app_language') {
        final normalized = WaveLocales.normalize(args['language']?.toString());
        if (normalized == null) continue;
        await SecureStorageService.saveLanguage(normalized);
        localeNotifier.value = Locale(normalized);
      }

      if (action == 'set_text_size') {
        final double size = (args['size'] as num?)?.toDouble() ?? 16.0;
        final clampedSize = size.clamp(12.0, 24.0);
        textSizeNotifier.value = clampedSize;
        await SecureStorageService.saveTextSize(clampedSize);
      }

      if (action == 'set_bold_text') {
        final bool enabled = args['enabled'] == true;
        boldTextOverrideNotifier.value = true;
        boldTextNotifier.value = enabled;
        await SecureStorageService.saveBoldText(enabled);
      }

      if (action == 'set_notification_setting') {
        final String setting = args['setting']?.toString() ?? '';
        final bool enabled = args['enabled'] != false;

        if (setting == 'master') {
          await NotificationPreferences.setNotificationsEnabled(enabled);
          if (!enabled) {
            await NotificationPreferences.setSoundEnabled(false);
            await NotificationPreferences.setVibrationEnabled(false);
            await NotificationPreferences.setShowTextEnabled(false);
          }
        } else if (setting == 'sound') {
          await NotificationPreferences.setSoundEnabled(enabled);
        } else if (setting == 'vibration') {
          await NotificationPreferences.setVibrationEnabled(enabled);
        } else if (setting == 'show_text') {
          await NotificationPreferences.setShowTextEnabled(enabled);
        }
      }
    }
  }

  Widget _panelShell({
    required BorderRadius radius,
    required Widget child,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.11)
        : Colors.black.withValues(alpha: 0.06);

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.38 : 0.11),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.18 : 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: borderColor,
          width: isDark ? 1.0 : 0.8,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        child: child,
      ),
    );
  }

  Widget _buildAgentAvatar({double size = 32, WaveAnimation? animation}) {
    return SizedBox(
      width: size,
      height: size,
      child: ClipOval(
        child: WaveAgent(
          animation: animation ?? _agentAnim,
          color: _agentColor,
          size: size,
        ),
      ),
    );
  }

  String _displayAgentName() {
    final name = _agentName.trim();
    return name.isEmpty ? 'Wave Agent' : name;
  }

  String? _statusSubtitle() {
    if (!_isLoading) return null;
    return _isReading ? S.of(context).aiReading : S.of(context).aiThinking;
  }

  MarkdownStyleSheet _markdownStyleSheet({
    required double fontSize,
    required double height,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final onSurface = theme.colorScheme.onSurface;
    final codeBg = isDark
        ? Colors.white.withValues(alpha: 0.09)
        : Colors.black.withValues(alpha: 0.06);

    return MarkdownStyleSheet.fromTheme(theme).copyWith(
      blockSpacing: 10,
      p: TextStyle(
        fontSize: fontSize,
        height: height,
        color: onSurface,
      ),
      strong: TextStyle(
        fontSize: fontSize,
        height: height,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      em: TextStyle(
        fontSize: fontSize,
        height: height,
        fontStyle: FontStyle.italic,
        color: onSurface,
      ),
      del: TextStyle(
        fontSize: fontSize,
        height: height,
        decoration: TextDecoration.lineThrough,
        color: onSurface,
      ),
      h1: TextStyle(
        fontSize: fontSize + 9,
        height: 1.24,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.4,
        color: onSurface,
      ),
      h1Padding: const EdgeInsets.only(top: 10, bottom: 4),
      h2: TextStyle(
        fontSize: fontSize + 6,
        height: 1.26,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
        color: onSurface,
      ),
      h2Padding: const EdgeInsets.only(top: 8, bottom: 3),
      h3: TextStyle(
        fontSize: fontSize + 3.5,
        height: 1.28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: onSurface,
      ),
      h3Padding: const EdgeInsets.only(top: 6, bottom: 2),
      h4: TextStyle(
        fontSize: fontSize + 2,
        height: 1.3,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      h5: TextStyle(
        fontSize: fontSize + 1,
        height: 1.32,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      h6: TextStyle(
        fontSize: fontSize,
        height: 1.32,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      listBullet: TextStyle(
        fontSize: fontSize,
        height: height,
        color: _agentColor,
        fontWeight: FontWeight.w700,
      ),
      tableHead: TextStyle(
        fontSize: fontSize - 1,
        height: 1.3,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      tableBody: TextStyle(
        fontSize: fontSize - 1,
        height: 1.32,
        color: onSurface,
      ),
      code: TextStyle(
        backgroundColor: codeBg,
        color: onSurface,
        fontSize: fontSize - 2,
      ),
      codeblockPadding: const EdgeInsets.all(10),
      codeblockDecoration: BoxDecoration(
        color: codeBg,
        borderRadius: BorderRadius.circular(12),
      ),
      blockquote: TextStyle(
        fontSize: fontSize,
        height: height,
        color: onSurface,
      ),
      blockquoteDecoration: BoxDecoration(
        color: _agentColor.withValues(alpha: isDark ? 0.12 : 0.07),
        borderRadius: const BorderRadius.horizontal(
          right: Radius.circular(10),
        ),
        border: Border(
          left: BorderSide(color: _agentColor, width: 3),
        ),
      ),
      blockquotePadding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
    );
  }

  _HeaderGeometry _headerGeometry() {
    final mq = MediaQuery.of(context);
    final scaler = mq.textScaler;
    final base = Theme.of(context).textTheme.bodyMedium ?? const TextStyle();
    final direction = Directionality.of(context);
    final maxTextWidth = math.max(100.0, mq.size.width - 160.0);

    double measure(String text, TextStyle style) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: base.merge(style)),
        textDirection: direction,
        textScaler: scaler,
        maxLines: 1,
        ellipsis: '…',
        textWidthBasis: TextWidthBasis.longestLine,
      )..layout(maxWidth: maxTextWidth);
      final width = painter.width;
      painter.dispose();
      return width;
    }

    const nameStyle = TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.2,
      height: 1.15,
    );
    const subtitleStyle = TextStyle(
      fontSize: 12.5,
      fontWeight: FontWeight.w600,
      height: 1.1,
    );

    final nameWidth = measure(_displayAgentName(), nameStyle);
    final showSubtitle = _statusSubtitle() != null;
    double textNeeded = nameWidth;
    if (showSubtitle) {
      double subtitleWidth = 0.0;
      for (final label in [S.of(context).aiReading, S.of(context).aiThinking]) {
        subtitleWidth = math.max(subtitleWidth, measure(label, subtitleStyle));
      }
      subtitleWidth += 5.5 + 4.5;
      textNeeded = math.max(nameWidth, subtitleWidth);
    }

    final textWidth = math.min(
      maxTextWidth,
      textNeeded.ceilToDouble() + 2.0,
    );

    final nameHeight = scaler.scale(17.0) * 1.15;
    final subtitleHeight = showSubtitle ? (1.0 + scaler.scale(12.5) * 1.1) : 0.0;
    final innerHeight = math.max(
      kAiHeaderAvatarSize,
      nameHeight + subtitleHeight,
    ).ceilToDouble() +
        1.0;

    final pillWidth = kAiPillBorder * 2 +
        kAiPillPadLeft +
        kAiHeaderAvatarSize +
        kAiPillAvatarGap +
        textWidth +
        kAiPillArrowGap +
        kAiPillArrowSize +
        kAiPillPadRight;

    return _HeaderGeometry(
      pillWidth: pillWidth,
      textWidth: textWidth,
      innerHeight: innerHeight,
    );
  }

  Widget _buildHeaderPill({
    required double content,
    required _HeaderGeometry geo,
  }) {
    final subtitle = _statusSubtitle();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    final pillFill = _isEditingAgent
        ? _agentColor.withValues(alpha: isDark ? 0.18 : 0.11)
        : (isDark
            ? Colors.white.withValues(alpha: 0.075)
            : Colors.black.withValues(alpha: 0.045));

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onVerticalDragStart: _handleTopDragStart,
      onVerticalDragUpdate: _handleTopDragUpdate,
      onVerticalDragEnd: _handleTopDragEnd,
      onVerticalDragCancel: () {
        if (mounted) setState(() => _isDraggingTop = false);
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          16,
          kAiHeaderPadTop,
          16,
          kAiHeaderPadBottom,
        ),
        child: Center(
          child: Opacity(
            opacity: content,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: content > 0.7 ? () => _toggleAgentSettings() : null,
                borderRadius: BorderRadius.circular(999),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  padding: const EdgeInsets.fromLTRB(
                    kAiPillPadLeft,
                    kAiPillPadVertical,
                    kAiPillPadRight,
                    kAiPillPadVertical,
                  ),
                  decoration: BoxDecoration(
                    color: pillFill,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: _isEditingAgent
                          ? _agentColor.withValues(alpha: 0.55)
                          : (isDark
                              ? Colors.white.withValues(alpha: 0.08)
                              : Colors.black.withValues(alpha: 0.04)),
                      width: kAiPillBorder,
                    ),
                  ),
                  child: SizedBox(
                    height: geo.innerHeight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: kAiHeaderAvatarSize,
                          height: kAiHeaderAvatarSize,
                        ),
                        const SizedBox(width: kAiPillAvatarGap),
                        SizedBox(
                          width: geo.textWidth,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _displayAgentName(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.2,
                                  height: 1.15,
                                ),
                              ),
                              if (subtitle != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 1),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 5.5,
                                        height: 5.5,
                                        decoration: BoxDecoration(
                                          color: _agentColor,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 4.5),
                                      Flexible(
                                        child: Text(
                                          subtitle,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w600,
                                            color: _agentColor,
                                            height: 1.1,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: kAiPillArrowGap),
                        AnimatedRotation(
                          turns: _isEditingAgent ? 0.5 : 0.0,
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                          child: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: kAiPillArrowSize,
                            color: _isEditingAgent
                                ? _agentColor
                                : onSurface.withValues(alpha: 0.45),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyGreeting() {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Center(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              S.of(context).hello,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.45,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              S.of(context).chem,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: kAiMessageFontSize,
                height: 1.4,
                fontWeight: FontWeight.w500,
                color: onSurface.withValues(alpha: 0.62),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThinkingBubble() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(top: 8, bottom: 4),
        padding: const EdgeInsets.fromLTRB(8, 7, 14, 7),
        decoration: BoxDecoration(
          color: _agentColor.withValues(alpha: isDark ? 0.14 : 0.08),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
            bottomRight: Radius.circular(22),
            bottomLeft: Radius.circular(8),
          ),
          border: Border.all(
            color: _agentColor.withValues(alpha: isDark ? 0.24 : 0.16),
            width: 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildAgentAvatar(size: 34),
            const SizedBox(width: 10),
            Text(
              _isReading ? S.of(context).aiReading : S.of(context).aiThinking,
              style: TextStyle(
                color: onSurface.withValues(alpha: 0.80),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserBubble(ChatMessage message) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final maxUserBubble = MediaQuery.of(context).size.width * 0.78;
    final onAgentColor =
        _agentColor.computeLuminance() > 0.72 ? Colors.black87 : Colors.white;
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.only(top: 6, bottom: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            GestureDetector(
              onLongPress: () => _copyToClipboard(message.text),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 11,
                ),
                constraints: BoxConstraints(maxWidth: maxUserBubble),
                decoration: BoxDecoration(
                  color: _agentColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(22),
                    topRight: Radius.circular(22),
                    bottomLeft: Radius.circular(22),
                    bottomRight: Radius.circular(6),
                  ),
                ),
                child: Text(
                  message.text,
                  style: TextStyle(
                    fontSize: kAiMessageFontSize,
                    height: 1.38,
                    color: onAgentColor,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2, right: 2),
              child: InkWell(
                onTap: () => _copyToClipboard(message.text),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: Icon(
                    Icons.copy_rounded,
                    size: 13.5,
                    color: onSurface.withValues(alpha: 0.36),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAiBubble(ChatMessage message) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final maxAiBubble = MediaQuery.of(context).size.width * 0.86;
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(top: 6, bottom: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              constraints: BoxConstraints(maxWidth: maxAiBubble),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.06)
                    : Colors.black.withValues(alpha: 0.04),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(22),
                  topRight: Radius.circular(22),
                  bottomRight: Radius.circular(22),
                  bottomLeft: Radius.circular(6),
                ),
              ),
              child: MarkdownBody(
                data: message.text,
                selectable: true,
                styleSheet: _markdownStyleSheet(
                  fontSize: kAiMessageFontSize,
                  height: 1.44,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2, left: 2),
              child: InkWell(
                onTap: () => _copyToClipboard(message.text),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: Icon(
                    Icons.copy_rounded,
                    size: 13.5,
                    color: onSurface.withValues(alpha: 0.36),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipItem(ChatMessage message) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: _TipCard(
        key: message.uid == _latestTipUid ? _latestTipKey : null,
        tips: message.tips,
        agentColor: _agentColor,
        styleSheet: _markdownStyleSheet(
          fontSize: kAiMessageFontSize,
          height: 1.44,
        ),
        copyTooltip: S.of(context).copy,
        onCopy: _copyToClipboard,
        onAsk: _askAboutTip,
      ),
    );
  }

  Widget _buildMessageList() {
    final loaderOffset = _isLoading ? 1 : 0;
    final itemCount = _messages.length + loaderOffset + (_loadingOlder ? 1 : 0);

    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (notification) {
        _onListMetrics(notification.metrics);
        return false;
      },
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (rect) {
          return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black,
              Colors.black,
              Colors.transparent,
            ],
            stops: [0.0, 0.035, 0.96, 1.0],
          ).createShader(rect);
        },
        child: ListView.builder(
          controller: _scrollController,
          reverse: true,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
          itemCount: itemCount,
          findChildIndexCallback: (key) {
            if (key is ValueKey<int>) {
              final i = _messages.indexWhere((m) => m.uid == key.value);
              if (i < 0) return null;
              return _messages.length - 1 - i + loaderOffset;
            }
            return null;
          },
          itemBuilder: (context, index) {
            if (index < loaderOffset) {
              return _buildThinkingBubble();
            }
            final messageIndex = _messages.length - 1 - (index - loaderOffset);
            if (messageIndex < 0) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: _agentColor,
                    ),
                  ),
                ),
              );
            }

            final message = _messages[messageIndex];
            final Widget item = message.isTip
                ? _buildTipItem(message)
                : (message.isUser
                    ? _buildUserBubble(message)
                    : _buildAiBubble(message));
            return KeyedSubtree(key: ValueKey<int>(message.uid), child: item);
          },
        ),
      ),
    );
  }

  Widget _buildResizeHandle({required bool showHandle}) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    if (!showHandle) {
      return const SizedBox(height: 8);
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _toggleTopStretch,
      onVerticalDragStart: _handleTopDragStart,
      onVerticalDragUpdate: _handleTopDragUpdate,
      onVerticalDragEnd: _handleTopDragEnd,
      onVerticalDragCancel: () {
        if (mounted) setState(() => _isDraggingTop = false);
      },
      child: SizedBox(
        height: 22,
        width: double.infinity,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOutCubic,
            width: _isDraggingTop ? 48 : 36,
            height: 4.5,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: _isDraggingTop
                  ? _agentColor.withValues(alpha: 0.85)
                  : onSurface.withValues(alpha: 0.22),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBody({required double content, required bool hasEntries}) {
    if (!_bodyMounted || !_historyReady || content <= 0.001) {
      return const SizedBox.shrink();
    }
    return IgnorePointer(
      ignoring: content < 0.6,
      child: Opacity(
        opacity: content,
        child: Transform.translate(
          offset: Offset(0, (1 - content) * 14),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 240),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: hasEntries
                ? KeyedSubtree(
                    key: const ValueKey('chat_list'),
                    child: _buildMessageList(),
                  )
                : KeyedSubtree(
                    key: const ValueKey('empty_greeting'),
                    child: _buildEmptyGreeting(),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _topPanel({
    required double expand,
    required double content,
    required bool showHandle,
    required _HeaderGeometry geo,
  }) {
    final hasEntries = _messages.isNotEmpty || _isLoading;
    final fullWidth = math.max(
      120.0,
      MediaQuery.of(context).size.width - kAiHorizontalMargin * 2,
    );

    final panelOpacity = Curves.easeOutCubic.transform(
      ((expand - 0.04) / 0.55).clamp(0.0, 1.0),
    );
    return Opacity(
      opacity: panelOpacity,
      child: _panelShell(
        radius: BorderRadius.circular(lerpDouble(24, 34, expand)!),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final h = math.max(constraints.maxHeight, 150.0);
            return OverflowBox(
              alignment: Alignment.topCenter,
              minWidth: fullWidth,
              maxWidth: fullWidth,
              minHeight: h,
              maxHeight: h,
              child: Column(
                children: [
                  _buildHeaderPill(content: content, geo: geo),
                  Expanded(
                    child: _buildTopBody(
                      content: content,
                      hasEntries: hasEntries,
                    ),
                  ),
                  Opacity(
                    opacity: content,
                    child: _buildResizeHandle(showHandle: showHandle),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildColorSwatch(Color color, bool isDark, Color gapColor) {
    final selected = _agentColor.toARGB32() == color.toARGB32();
    final isLight = color.computeLuminance() > 0.72;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _selectAgentColor(color),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 34, maxHeight: 34),
            child: AspectRatio(
              aspectRatio: 1,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                padding: EdgeInsets.all(selected ? 2.5 : 0.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? gapColor : Colors.transparent,
                  border: selected
                      ? Border.all(color: color, width: 2.2)
                      : null,
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: color.withValues(
                              alpha: isDark ? 0.48 : 0.30,
                            ),
                            blurRadius: 9,
                            spreadRadius: 0.4,
                          ),
                        ]
                      : null,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: !selected
                        ? Border.all(
                            color: isLight
                                ? Colors.black.withValues(
                                    alpha: isDark ? 0.18 : 0.14,
                                  )
                                : (isDark ? Colors.white : Colors.black)
                                    .withValues(alpha: 0.08),
                            width: 0.8,
                          )
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsSection() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final surfaceFill = isDark
        ? Colors.white.withValues(alpha: 0.06)
        : Colors.black.withValues(alpha: 0.04);
    final hairline = isDark
        ? Colors.white.withValues(alpha: 0.09)
        : Colors.black.withValues(alpha: 0.07);
    final firstColorRow = _presetAgentColors.take(7).toList();
    final secondColorRow = _presetAgentColors.skip(7).take(7).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(5, 5, 5, 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 6),
            child: Row(
              children: [
                _buildAgentAvatar(size: 30, animation: WaveAnimation.idle),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    _displayAgentName(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            decoration: BoxDecoration(
              color: surfaceFill,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: hairline, width: 1.0),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: firstColorRow
                      .map((c) => _buildColorSwatch(c, isDark, theme.cardColor))
                      .toList(),
                ),
                const SizedBox(height: 12),
                Row(
                  children: secondColorRow
                      .map((c) => _buildColorSwatch(c, isDark, theme.cardColor))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatInputField() {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return ConstrainedBox(
      key: const ValueKey('chat_input_field'),
      constraints: const BoxConstraints(minHeight: 46),
      child: Align(
        alignment: Alignment.centerLeft,
        child: TextField(
          controller: _inputController,
          focusNode: _chatInputFocusNode,
          textCapitalization: TextCapitalization.sentences,
          keyboardType: TextInputType.multiline,
          textAlignVertical: TextAlignVertical.center,
          minLines: 1,
          maxLines: kAiInputMaxLines,
          cursorColor: _agentColor,
          style: const TextStyle(
            fontSize: kAiMessageFontSize,
            height: 1.3,
          ),
          strutStyle: const StrutStyle(
            fontSize: kAiMessageFontSize,
            height: 1.3,
            forceStrutHeight: true,
          ),
          decoration: InputDecoration(
            hintText: S.of(context).vvedzapros,
            hintStyle: TextStyle(
              fontSize: kAiMessageFontSize,
              height: 1.3,
              color: onSurface.withValues(alpha: 0.44),
            ),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10.5,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAgentNameField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final surfaceFill = isDark
        ? Colors.white.withValues(alpha: 0.06)
        : Colors.black.withValues(alpha: 0.04);
    final hairline = isDark
        ? Colors.white.withValues(alpha: 0.09)
        : Colors.black.withValues(alpha: 0.07);
    final nameFocused = _agentNameFocusNode.hasFocus;

    return AnimatedContainer(
      key: const ValueKey('agent_name_field'),
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      height: 46,
      decoration: BoxDecoration(
        color: surfaceFill,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(
          color: nameFocused
              ? _agentColor.withValues(alpha: 0.78)
              : hairline,
          width: nameFocused ? 1.4 : 1.0,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: TextField(
              controller: _agentNameController,
              focusNode: _agentNameFocusNode,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.done,
              textAlignVertical: TextAlignVertical.center,
              maxLines: 1,
              inputFormatters: const [
                _RuneLimitFormatter(kAgentNameMaxLength),
              ],
              cursorColor: _agentColor,
              style: const TextStyle(
                fontSize: 17.5,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.1,
                height: 1.2,
              ),
              decoration: InputDecoration(
                hintText: 'Wave Agent',
                hintStyle: TextStyle(
                  fontSize: 17.5,
                  fontWeight: FontWeight.w500,
                  color: onSurface.withValues(alpha: 0.36),
                  height: 1.2,
                ),
                isCollapsed: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.fromLTRB(
                  16,
                  0,
                  _agentNameController.text.isNotEmpty ? 4 : 16,
                  0,
                ),
              ),
              onChanged: (val) {
                setState(() {
                  _agentName = val;
                });
              },
              onSubmitted: (_) => _confirmAgentSettings(),
            ),
          ),
          if (nameFocused && _agentNameController.text.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 6, right: 2),
              child: Text(
                '${_agentNameController.text.runes.length}/$kAgentNameMaxLength',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color:
                      _agentNameController.text.runes.length >=
                              kAgentNameMaxLength
                          ? _agentColor
                          : onSurface.withValues(alpha: 0.38),
                ),
              ),
            ),
          if (_agentNameController.text.isNotEmpty)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                _agentNameController.clear();
                setState(() {
                  _agentName = '';
                });
              },
              child: SizedBox(
                width: 40,
                height: 46,
                child: Icon(
                  Icons.cancel_rounded,
                  size: 18,
                  color: onSurface.withValues(alpha: 0.38),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _bottomPanel({required double content}) {
    final onAgentColor =
        _agentColor.computeLuminance() > 0.72 ? Colors.black87 : Colors.white;

    return _panelShell(
      radius: BorderRadius.circular(34),
      child: Opacity(
        opacity: content,
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.all(11),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizeTransition(
                sizeFactor: _settingsExpand,
                axisAlignment: 1.0,
                child: FadeTransition(
                  opacity: _settingsExpand,
                  child: _buildSettingsSection(),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 190),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      layoutBuilder: (currentChild, previousChildren) {
                        return Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            ...previousChildren,
                            if (currentChild != null) currentChild,
                          ],
                        );
                      },
                      child: _isEditingAgent
                          ? _buildAgentNameField()
                          : _buildChatInputField(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _inputController,
                    builder: (context, value, _) {
                      final canSend = value.text.trim().isNotEmpty;
                      final isActive =
                          _isEditingAgent || canSend || _isLoading;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: isActive
                              ? _agentColor
                              : _agentColor.withValues(alpha: 0.72),
                          shape: BoxShape.circle,
                          boxShadow: isActive
                              ? [
                                  BoxShadow(
                                    color: _agentColor.withValues(alpha: 0.30),
                                    blurRadius: 10,
                                    offset: const Offset(0, 3),
                                  ),
                                ]
                              : const [],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          shape: const CircleBorder(),
                          clipBehavior: Clip.antiAlias,
                          child: IconButton(
                            onPressed: _isEditingAgent
                                ? _confirmAgentSettings
                                : (_isLoading ? null : _sendMessage),
                            padding: EdgeInsets.zero,
                            icon: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 180),
                              switchInCurve: Curves.easeOutBack,
                              switchOutCurve: Curves.easeInCubic,
                              transitionBuilder: (child, anim) {
                                return ScaleTransition(
                                  scale: anim,
                                  child: FadeTransition(
                                    opacity: anim,
                                    child: child,
                                  ),
                                );
                              },
                              child: _isEditingAgent
                                  ? Icon(
                                      Icons.check_rounded,
                                      key: const ValueKey('btn_save_settings'),
                                      color: onAgentColor,
                                      size: 24,
                                    )
                                  : _isLoading
                                      ? SizedBox(
                                          key: const ValueKey('btn_loading'),
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            color: onAgentColor,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Icon(
                                          Icons.arrow_upward_rounded,
                                          key: const ValueKey('btn_send'),
                                          color: onAgentColor,
                                          size: 23,
                                        ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final viewInsetsBottom = mediaQuery.viewInsets.bottom;
    final safeTop = mediaQuery.padding.top + 8.0;
    final hasMessages = _messages.isNotEmpty || _isLoading;
    final showHandle = viewInsetsBottom == 0;
    final geo = _headerGeometry();
    final startAvatarSize = aiStartAvatarSize(widget.startTopRect);

    return Material(
      type: MaterialType.transparency,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _controller,
          _contentController,
          _settingsController,
          _stretchController,
        ]),
        builder: (context, child) {
          final expand = _expand.value;
          final topContent = _topContent.value;
          final bottomContent = _bottomContent.value;
          final scrimOpacity = (isDark ? 0.44 : 0.24) * _scrim.value;
          final avatarSize = lerpDouble(
            startAvatarSize,
            kAiHeaderAvatarSize,
            expand,
          )!;

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _close,
                  child: ColoredBox(
                    color: Colors.black.withValues(alpha: scrimOpacity),
                  ),
                ),
              ),
              Positioned.fill(
                child: CustomMultiChildLayout(
                  delegate: _AiOverlayLayoutDelegate(
                    startTopRect: widget.startTopRect,
                    startBottomRect: widget.startBottomRect,
                    expand: expand,
                    stretch: _stretchController.value,
                    viewInsetsBottom: viewInsetsBottom,
                    safeTop: safeTop,
                    hasMessages: hasMessages,
                    startAvatarSize: startAvatarSize,
                    pillWidth: geo.pillWidth,
                    pillInnerHeight: geo.innerHeight,
                    metrics: _stretchMetrics,
                  ),
                  children: [
                    LayoutId(
                      id: _AiLayoutSlot.top,
                      child: _topPanel(
                        expand: expand,
                        content: topContent,
                        showHandle: showHandle,
                        geo: geo,
                      ),
                    ),
                    LayoutId(
                      id: _AiLayoutSlot.bottom,
                      child: IgnorePointer(
                        ignoring: bottomContent < 0.5,
                        child: Opacity(
                          opacity: Curves.easeInCubic.transform(
                            ((expand - 0.12) / 0.78).clamp(0.0, 1.0),
                          ),
                          child: _bottomPanel(content: bottomContent),
                        ),
                      ),
                    ),
                    LayoutId(
                      id: _AiLayoutSlot.avatar,
                      child: IgnorePointer(
                        child: _buildAgentAvatar(
                          size: avatarSize,
                          animation: (!_closing && expand < 0.06)
                              ? WaveAnimation.sleeping
                              : _agentAnim,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

DateTime? _lastChatPull;

class _HeaderGeometry {
  final double pillWidth;
  final double textWidth;
  final double innerHeight;

  const _HeaderGeometry({
    required this.pillWidth,
    required this.textWidth,
    required this.innerHeight,
  });
}

class _AiOverlayLayoutDelegate extends MultiChildLayoutDelegate {
  final Rect startTopRect;
  final Rect startBottomRect;
  final double expand;
  final double stretch;
  final double viewInsetsBottom;
  final double safeTop;
  final bool hasMessages;
  final double startAvatarSize;
  final double pillWidth;
  final double pillInnerHeight;
  final _StretchMetrics metrics;

  _AiOverlayLayoutDelegate({
    required this.startTopRect,
    required this.startBottomRect,
    required this.expand,
    required this.stretch,
    required this.viewInsetsBottom,
    required this.safeTop,
    required this.hasMessages,
    required this.startAvatarSize,
    required this.pillWidth,
    required this.pillInnerHeight,
    required this.metrics,
  });

  @override
  void performLayout(Size size) {
    final targetWidth = math.max(120.0, size.width - kAiHorizontalMargin * 2);
    final bottomMargin = viewInsetsBottom > 0 ? 8.0 : 0.0;
    final bottomEdge = math.min(
      startBottomRect.bottom,
      size.height - viewInsetsBottom - bottomMargin,
    );

    final maxBottomHeight = math.max(
      kAiBottomCompactHeight,
      bottomEdge - safeTop - 92.0,
    );

    final bottomSize = layoutChild(
      _AiLayoutSlot.bottom,
      BoxConstraints(
        minWidth: targetWidth,
        maxWidth: targetWidth,
        minHeight: 0,
        maxHeight: maxBottomHeight,
      ),
    );

    final targetBottomRect = Rect.fromLTRB(
      kAiHorizontalMargin,
      bottomEdge - bottomSize.height,
      size.width - kAiHorizontalMargin,
      bottomEdge,
    );

    final bottomDx = lerpDouble(
      startBottomRect.center.dx - targetBottomRect.center.dx,
      0.0,
      expand,
    )!;
    final bottomDy = lerpDouble(
      startBottomRect.bottom - targetBottomRect.bottom,
      0.0,
      expand,
    )!;

    positionChild(
      _AiLayoutSlot.bottom,
      Offset(targetBottomRect.left + bottomDx, targetBottomRect.top + bottomDy),
    );

    final maxTopBottom = targetBottomRect.top - kAiPanelGap;
    final preferredTopY = math.max(safeTop, startTopRect.top);
    final minComfortableTopHeight = hasMessages ? 220.0 : 180.0;
    final availableAtPreferred = maxTopBottom - preferredTopY;
    final effectiveTopY = availableAtPreferred < minComfortableTopHeight
        ? math.max(
            safeTop,
            preferredTopY - (minComfortableTopHeight - availableAtPreferred),
          )
        : preferredTopY;

    final maxAvailableTopHeight = math.max(
      58.0,
      maxTopBottom - effectiveTopY,
    );

    final midHeight = math.min(
      maxAvailableTopHeight,
      math.max(240.0, size.height * 0.44),
    );

    metrics.span = math.max(0.0, maxAvailableTopHeight - midHeight);

    final desiredTopHeight =
        lerpDouble(midHeight, maxAvailableTopHeight, stretch)!;

    final targetTopRect = Rect.fromLTRB(
      kAiHorizontalMargin,
      effectiveTopY,
      size.width - kAiHorizontalMargin,
      effectiveTopY + desiredTopHeight,
    );

    final topRect = Rect.lerp(startTopRect, targetTopRect, expand)!;

    layoutChild(
      _AiLayoutSlot.top,
      BoxConstraints.tightFor(
        width: math.max(1.0, topRect.width),
        height: math.max(1.0, topRect.height),
      ),
    );
    positionChild(_AiLayoutSlot.top, topRect.topLeft);

    if (hasChild(_AiLayoutSlot.avatar)) {
      final avatarSize = lerpDouble(
        startAvatarSize,
        kAiHeaderAvatarSize,
        expand,
      )!;
      final targetLeft = targetTopRect.center.dx -
          pillWidth / 2 +
          kAiPillBorder +
          kAiPillPadLeft;
      final targetTop = targetTopRect.top +
          kAiHeaderPadTop +
          kAiPillBorder +
          kAiPillPadVertical +
          (pillInnerHeight - kAiHeaderAvatarSize) / 2;
      final targetCenter = Offset(
        targetLeft + kAiHeaderAvatarSize / 2,
        targetTop + kAiHeaderAvatarSize / 2,
      );
      final center = Offset.lerp(startTopRect.center, targetCenter, expand)!;

      layoutChild(
        _AiLayoutSlot.avatar,
        BoxConstraints.tight(Size(avatarSize, avatarSize)),
      );
      positionChild(
        _AiLayoutSlot.avatar,
        Offset(center.dx - avatarSize / 2, center.dy - avatarSize / 2),
      );
    }
  }

  @override
  bool shouldRelayout(covariant _AiOverlayLayoutDelegate oldDelegate) {
    return oldDelegate.startTopRect != startTopRect ||
        oldDelegate.startBottomRect != startBottomRect ||
        oldDelegate.expand != expand ||
        oldDelegate.stretch != stretch ||
        oldDelegate.viewInsetsBottom != viewInsetsBottom ||
        oldDelegate.safeTop != safeTop ||
        oldDelegate.hasMessages != hasMessages ||
        oldDelegate.startAvatarSize != startAvatarSize ||
        oldDelegate.pillWidth != pillWidth ||
        oldDelegate.pillInnerHeight != pillInnerHeight;
  }
}

class _MiniCircleIconButton extends StatelessWidget {
  final IconData icon;
  final double iconSize;
  final bool enabled;
  final String? tooltip;
  final VoidCallback onTap;

  const _MiniCircleIconButton({
    required this.icon,
    this.iconSize = 18,
    required this.enabled,
    this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    final button = Material(
      color: isDark
          ? Colors.white.withValues(alpha: enabled ? 0.08 : 0.03)
          : Colors.black.withValues(alpha: enabled ? 0.05 : 0.02),
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: enabled ? onTap : null,
        child: SizedBox(
          width: 28,
          height: 28,
          child: Icon(
            icon,
            size: iconSize,
            color: onSurface.withValues(alpha: enabled ? 0.78 : 0.25),
          ),
        ),
      ),
    );

    if (tooltip != null && tooltip!.isNotEmpty) {
      return Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}

class _RuneLimitFormatter extends TextInputFormatter {
  final int maxLength;

  const _RuneLimitFormatter(this.maxLength);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.runes.length <= maxLength) return newValue;
    final cut = String.fromCharCodes(newValue.text.runes.take(maxLength));
    return TextEditingValue(
      text: cut,
      selection: TextSelection.collapsed(offset: cut.length),
    );
  }
}

class _TipCard extends StatefulWidget {
  final List<String> tips;
  final Color agentColor;
  final MarkdownStyleSheet styleSheet;
  final String copyTooltip;
  final ValueChanged<String> onCopy;
  final ValueChanged<String> onAsk;

  const _TipCard({
    super.key,
    required this.tips,
    required this.agentColor,
    required this.styleSheet,
    required this.copyTooltip,
    required this.onCopy,
    required this.onAsk,
  });

  @override
  State<_TipCard> createState() => _TipCardState();
}

class _TipCardState extends State<_TipCard> {
  int _page = 0;

  void _go(int delta) {
    final next = (_page + delta).clamp(0, widget.tips.length - 1);
    if (next == _page) return;
    HapticFeedback.selectionClick();
    setState(() => _page = next);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final onSurface = theme.colorScheme.onSurface;
    final color = widget.agentColor;
    final tips = widget.tips;
    final page = _page.clamp(0, tips.length - 1);
    final current = tips[page];

    final onAgentColor =
        color.computeLuminance() > 0.72 ? Colors.black87 : Colors.white;
    final cardFillTop = color.withValues(alpha: isDark ? 0.14 : 0.085);
    final cardFillBottom = isDark
        ? Colors.white.withValues(alpha: 0.03)
        : Colors.black.withValues(alpha: 0.015);
    final cardBorder = color.withValues(alpha: isDark ? 0.28 : 0.20);

    final badgeLabel = tips.length > 1
        ? S.of(context).tipOf(page + 1, tips.length)
        : S.of(context).tipLabel;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragEnd: tips.length > 1
          ? (details) {
              final v = details.primaryVelocity ?? 0.0;
              if (v < -250) {
                _go(1);
              } else if (v > 250) {
                _go(-1);
              }
            }
          : null,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [cardFillTop, cardFillBottom],
          ),
          border: Border.all(color: cardBorder, width: 1.0),
        ),
        padding: const EdgeInsets.fromLTRB(16, 13, 14, 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4.5,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: isDark ? 0.24 : 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_awesome_rounded, size: 14, color: color),
                      const SizedBox(width: 5),
                      Text(
                        badgeLabel,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: color,
                          letterSpacing: 0.1,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (tips.length > 1) ...[
                  _MiniCircleIconButton(
                    icon: Icons.chevron_left_rounded,
                    enabled: page > 0,
                    onTap: () => _go(-1),
                  ),
                  const SizedBox(width: 4),
                  _MiniCircleIconButton(
                    icon: Icons.chevron_right_rounded,
                    enabled: page < tips.length - 1,
                    onTap: () => _go(1),
                  ),
                  const SizedBox(width: 6),
                ],
                _MiniCircleIconButton(
                  icon: Icons.copy_rounded,
                  iconSize: 14,
                  tooltip: widget.copyTooltip,
                  enabled: true,
                  onTap: () => widget.onCopy(current),
                ),
              ],
            ),
            const SizedBox(height: 12),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                layoutBuilder: (currentChild, previousChildren) {
                  return Stack(
                    fit: StackFit.passthrough,
                    alignment: Alignment.topLeft,
                    children: [
                      ...previousChildren,
                      if (currentChild != null) currentChild,
                    ],
                  );
                },
                child: KeyedSubtree(
                  key: ValueKey<int>(page),
                  child: MarkdownBody(
                    data: current,
                    selectable: true,
                    styleSheet: widget.styleSheet,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                if (tips.length > 1)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(tips.length, (i) {
                      final active = i == page;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        width: active ? 20 : 6,
                        height: 6,
                        margin: const EdgeInsets.only(right: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color: active
                              ? color
                              : onSurface.withValues(
                                  alpha: isDark ? 0.24 : 0.16,
                                ),
                        ),
                      );
                    }),
                  )
                else
                  const SizedBox.shrink(),
                const Spacer(),
                Material(
                  color: color,
                  borderRadius: BorderRadius.circular(999),
                  child: InkWell(
                    onTap: () => widget.onAsk(current),
                    borderRadius: BorderRadius.circular(999),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 9,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            S.of(context).exploreTip,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: onAgentColor,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 16,
                            color: onAgentColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// this code was written by WAVES