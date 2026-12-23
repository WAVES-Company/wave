import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:wave/services/ai_tip_service.dart';
import 'package:wave/services/waveAi.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/storage/secure_wave_agent.dart';
import 'package:wave/widgets/subscription_bottom_sheet.dart';
import 'package:wave/widgets/wave_glass_button.dart';

class AiEntryHost extends StatefulWidget {
  final String? currentGoalId;
  final String uiScreen;
  final String? tipScopeKey;
  final String? tipFingerprint;
  final Map<String, dynamic>? tipContext;
  final PreferredSizeWidget Function(
    BuildContext context,
    List<Widget> aiActions,
  )? appBarBuilder;
  final Widget body;
  final bool extendBodyBehindAppBar;

  const AiEntryHost({
    super.key,
    this.currentGoalId,
    this.uiScreen = 'goal',
    this.tipScopeKey,
    this.tipFingerprint,
    this.tipContext,
    this.appBarBuilder,
    required this.body,
    this.extendBodyBehindAppBar = false,
  });

  @override
  State<AiEntryHost> createState() => _AiEntryHostState();
}

class _AiEntryHostState extends State<AiEntryHost> {
  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _aiButtonKey = GlobalKey();
  final ValueNotifier<double> _expandProgress = ValueNotifier<double>(0);

  bool _subscribed = false;
  bool _isAiOpen = false;
  String? _tip;
  Rect? _aiStartTopRect;
  Rect? _aiStartBottomRect;

  @override
  void initState() {
    super.initState();
    _loadSub();
    AiTipService.tipNotifier.addListener(_onTipNotifier);
  }

  @override
  void didUpdateWidget(covariant AiEntryHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tipFingerprint != widget.tipFingerprint ||
        oldWidget.tipScopeKey != widget.tipScopeKey) {
      _loadCachedTipOnly();
    }
  }

  @override
  void dispose() {
    AiTipService.tipNotifier.removeListener(_onTipNotifier);
    _expandProgress.dispose();
    super.dispose();
  }

  void _onTipNotifier() {
    final key = widget.tipScopeKey;
    if (key == null) return;
    final tip = AiTipService.peek(key);
    if (tip != _tip && mounted) setState(() => _tip = tip);
  }

  Future<void> _loadSub() async {
    final sub = await SecureStorageService.isSubscribed();
    if (!mounted) return;
    setState(() => _subscribed = sub);
    if (sub) await _loadCachedTipOnly();
  }

  Future<void> _loadCachedTipOnly() async {
    final scope = widget.tipScopeKey;
    if (!_subscribed || scope == null) return;
    final tip = await AiTipService.getCached(scope);
    if (!mounted) return;
    if (tip != _tip) setState(() => _tip = tip);
  }

  Future<void> _ensureTipLazy() async {
    final scope = widget.tipScopeKey;
    final fp = widget.tipFingerprint;
    final ctx = widget.tipContext;
    if (!_subscribed || scope == null || fp == null || ctx == null) return;
    if (_tip != null && _tip!.trim().isNotEmpty) return;

    final locale = Localizations.localeOf(context).languageCode;
    final tip = await AiTipService.ensureTip(
      scopeKey: scope,
      fingerprint: fp,
      localeCode: locale,
      contextPayload: {
        ...ctx,
        'uiScreen': widget.uiScreen,
        'currentGoalId': widget.currentGoalId,
      },
    );
    if (!mounted) return;
    if (tip != _tip) setState(() => _tip = tip);
  }

  Rect? _rectOf(GlobalKey key) {
    final overlayContext = _stackKey.currentContext;
    final targetContext = key.currentContext;
    if (overlayContext == null || targetContext == null) return null;

    final overlayBox = overlayContext.findRenderObject() as RenderBox?;
    final targetBox = targetContext.findRenderObject() as RenderBox?;
    if (overlayBox == null || targetBox == null) return null;

    final global = targetBox.localToGlobal(Offset.zero);
    final local = overlayBox.globalToLocal(global);
    return local & targetBox.size;
  }

  void _openAi() {
    if (!_subscribed) {
      showSubscriptionBottomSheet(context);
      return;
    }

    final top = _rectOf(_aiButtonKey);
    if (top == null) return;

    final size = MediaQuery.sizeOf(context);
    final padding = MediaQuery.paddingOf(context);
    final bottom = Rect.fromLTWH(
      (size.width - 48) / 2,
      size.height - padding.bottom - 72,
      48,
      48,
    );

    _expandProgress.value = 0;
    setState(() {
      _aiStartTopRect = top;
      _aiStartBottomRect = bottom;
      _isAiOpen = true;
    });
    _ensureTipLazy();
  }

  Future<void> _closeAi() async {
    if (!mounted) return;
    _expandProgress.value = 0;
    setState(() => _isAiOpen = false);
  }

  List<Widget> _aiActions() {
    final rightPad = (!kIsWeb && Platform.isLinux) ? 22.0 : 14.0;
    final hasAlert =
        _subscribed && _tip != null && _tip!.trim().isNotEmpty;

    return [
      Padding(
        padding: EdgeInsets.only(right: rightPad),
        child: Center(
          child: Opacity(
            opacity: _isAiOpen ? 0 : 1,
            child: KeyedSubtree(
              key: _aiButtonKey,
              child: ValueListenableBuilder<WaveAgentProfile>(
                valueListenable: SecureWaveAgentStorageService.notifier,
                builder: (context, agentProfile, _) {
                  return WaveGlassButton(
                    onPressed: _openAi,
                    child: WaveAgentSleepingBadge(
                      agentColor: agentProfile.color,
                      agentName: agentProfile.name,
                      size: 36,
                      hasAlert: hasAlert,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final actions = _aiActions();
    final appBar = widget.appBarBuilder?.call(context, actions);

    return Stack(
      key: _stackKey,
      fit: StackFit.expand,
      children: [
        Scaffold(
          extendBodyBehindAppBar: widget.extendBodyBehindAppBar,
          appBar: appBar,
          body: widget.body,
        ),
        if (_isAiOpen &&
            _aiStartTopRect != null &&
            _aiStartBottomRect != null)
          AiPanelsOverlay(
            startTopRect: _aiStartTopRect!,
            startBottomRect: _aiStartBottomRect!,
            expandProgress: _expandProgress,
            onClose: _closeAi,
            currentGoalId: widget.currentGoalId,
            uiScreen: widget.uiScreen,
            seedTip: _tip,
          ),
      ],
    );
  }
}

// this code was written by WAVES