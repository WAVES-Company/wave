import 'dart:async';
import 'dart:io' show Platform;
import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/liquid_glass/liquid_glass.dart';
import 'package:wave/pages/addgoals.dart';
import 'package:wave/pages/homepage/profile/subscription.dart';
import 'package:wave/pages/homepage/statistics/statistics.dart';
import 'package:wave/services/ai_tip_service.dart';
import 'package:wave/services/waveAi.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/storage/model/money_goal_model.dart';
import 'package:wave/pages/homepage/goals/moneygoal/moneygoalPage.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart';
import 'package:wave/services/reminder_sync.dart';
import 'package:wave/pages/authpage.dart';
import 'package:wave/pages/homepage/planner/planner.dart';
import 'package:wave/pages/homepage/profile/help.dart';
import 'package:wave/pages/homepage/profile/devices.dart';
import 'package:wave/services/device_service.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart'
    as rgp
    show TaskNotificationService;
import 'package:wave/widgets/home_banner.dart';
import 'package:wave/pages/homepage/profile/profile.dart';
import 'package:wave/pages/homepage/profile/settingsapp.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart' as inset;
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/storage/local_data_bus.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/storage/secure_goals.dart';
import 'package:wave/storage/secure_money_goals.dart';
import 'package:wave/platform/os.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wave/storage/secure_planner.dart';
import 'package:wave/widgets/subscription_bottom_sheet.dart';
import 'package:wave/widgets/water_island.dart';
import 'package:wave/services/wave_connect_service.dart';
import 'package:wave/widgets/wave_dialog.dart';
import 'package:wave/storage/secure_wave_agent.dart';
import 'package:wave/storage/local_user_wipe.dart';
import 'package:wave/main.dart' show isLockedNotifier, pinEnabledNotifier;

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _HomepageState();
}

enum TimePeriod { week, month, year }

bool waveServerSubscribed = false;

class _HomepageState extends State<Homepage> with WidgetsBindingObserver {
  Uint8List? profileImageBytes;
  int currentPageIndex = 0;
  String usrnm = "";
  String ml = "";
  bool _isSubscribed = false;
  Key avatarKey = UniqueKey();
  List<GoalModel> goals = [];
  List<MoneyGoalModel> moneyGoals = [];
  List<dynamic> allGoals = [];
  final GlobalKey<PlannerPageState> _plannerKey = GlobalKey<PlannerPageState>();
  final GlobalKey<HomeBannerState> _bannerKey = GlobalKey<HomeBannerState>();
  DateTime? _subExpiry;
  Timer? _deviceTimer;
  bool _loggingOut = false;
  bool _isGoalCreationOpen = false;
  GoalModel? _editingRegularGoal;
  MoneyGoalModel? _editingMoneyGoal;
  bool _animateNavSelection = true;
  final ValueNotifier<double> _goalExpandProgress = ValueNotifier<double>(0);
  final GlobalKey _overlayStackKey = GlobalKey();
  final GlobalKey _addButtonKey = GlobalKey();
  final GlobalKey _bottomNavKey = GlobalKey();
  Rect? _goalStartTopRect;
  Rect? _goalStartBottomRect;
  final GlobalKey _aiButtonKey = GlobalKey();
  Rect? _aiStartTopRect;
  Rect? _aiStartBottomRect;
  bool _isAiPanelOpen = false;
  final ScrollController _goalsScrollController = ScrollController();
  final GlobalKey _newGoalCardKey = GlobalKey();
  String? _animatingGoalId;
  final GlobalKey _newMoneyGoalCardKey = GlobalKey();
  String? _animatingMoneyGoalId;
  double _slotT = 1;
  Timer? _localGoalsDebounce;

  String formatAmount(double amount) {
    return amount == amount.truncateToDouble()
        ? amount.toInt().toString()
        : amount.toString();
  }

  TimePeriod selectedPeriod = TimePeriod.week;
  String _getPeriodLabel(TimePeriod period) {
    switch (period) {
      case TimePeriod.week:
        return S.of(context).znd;
      case TimePeriod.month:
        return S.of(context).zmc;
      case TimePeriod.year:
        return S.of(context).zgd;
    }
  }

  Widget _buildGlassButton({
    required BuildContext context,
    required VoidCallback onPressed,
    required Widget child,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 48,
        height: 48,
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
                    Colors.white.withOpacity(0.75),
                    Colors.white.withOpacity(0.35),
                  ],
          ),
          border: Border.all(
            color: Colors.white.withOpacity(isDark ? 0.22 : 0.55),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.35 : 0.08),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        child: child,
      ),
    );
  }

  bool _isDateExpired(String dateStr) {
    try {
      final parts = dateStr.split('.');
      if (parts.length != 3) return false;
      final date = DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
      return date.isBefore(
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
      );
    } catch (_) {
      return false;
    }
  }

  String get _aiUiScreen {
    switch (currentPageIndex) {
      case 1:
        return 'planner';
      case 2:
        return 'statistics';
      case 3:
        return 'profile';
      case 0:
      default:
        return 'goals';
    }
  }

  String get _aiTipScopeKey {
    switch (currentPageIndex) {
      case 1:
        return 'home_planner';
      case 2:
        return 'stats';
      case 3:
        return 'home_profile';
      case 0:
      default:
        return 'home_goals';
    }
  }

  final Map<String, String> _readAiTips = {};

  bool get _aiHasTipAlert {
    if (!_isSubscribed) return false;
    final scope = _aiTipScopeKey;
    final tip = AiTipService.peek(scope);
    if (tip == null || tip.trim().isEmpty) return false;
    return _readAiTips[scope] != tip;
  }

  void _markAiTipRead() {
    final scope = _aiTipScopeKey;
    final tip = AiTipService.peek(scope);
    if (tip != null && tip.trim().isNotEmpty) {
      _readAiTips[scope] = tip;
    }
  }

  String? get _aiSeedTip {
    if (!_isSubscribed) return null;
    return AiTipService.peek(_aiTipScopeKey);
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    AiTipService.tipNotifier.addListener(_onAiTipChanged);
    LocalDataBus.goals.addListener(_onLocalGoalsChanged);
    LocalDataBus.moneyGoals.addListener(_onLocalGoalsChanged);

    unawaited(loadUser(includeRemote: false));

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;


      unawaited(loadUser(includeRemote: true));

      if (Supabase.instance.client.auth.currentUser == null) return;

      Future<void>.delayed(const Duration(milliseconds: 900), () {
        if (!mounted) return;
        _runBackgroundSync();
      });

      Future<void>.delayed(const Duration(milliseconds: 1500), () {
        if (!mounted) return;
        unawaited(_bootstrapDevices());
      });

      try {
        await WaveConnectService.instance.start();
        debugPrint('[WAVE CONNECT] Automatic startup completed');
      } catch (e) {
        debugPrint('[WAVE CONNECT] Automatic startup error: $e');
      }
    });

    _deviceTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _checkDevice(force: true),
    );
  }

  Future<void> _bootstrapDevices() async {
    await _checkDevice(force: true);
    if (!mounted || _loggingOut) return;
    await DeviceService.startWatching(() {
      unawaited(_remoteLogout());
    });
  }

  void _onAiTipChanged() {
    if (mounted) setState(() {});
  }

  void _onLocalGoalsChanged() {
    _localGoalsDebounce?.cancel();
    _localGoalsDebounce = Timer(const Duration(milliseconds: 60), () {
      if (mounted) unawaited(_reloadGoalsFromLocal());
    });
  }

  @override
  void dispose() {
    AiTipService.tipNotifier.removeListener(_onAiTipChanged);
    LocalDataBus.goals.removeListener(_onLocalGoalsChanged);
    LocalDataBus.moneyGoals.removeListener(_onLocalGoalsChanged);
    _localGoalsDebounce?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _deviceTimer?.cancel();
    unawaited(DeviceService.stopWatching());
    _goalExpandProgress.dispose();
    _goalsScrollController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_checkDevice(force: true));
      unawaited(
        DataSyncService.syncUpThenDown().then((_) {
          if (mounted) unawaited(_reloadGoalsFromLocal());
        }),
      );
    }
  }

  Future<void> _checkDevice({bool force = false}) async {
    if (Supabase.instance.client.auth.currentUser == null) return;
    final result = await DeviceService.sync(force: force);
    if (result == DeviceSyncResult.removed) {
      await _remoteLogout();
    } else if (result == DeviceSyncResult.ok) {
      await DeviceService.startWatching(() {
        unawaited(_remoteLogout());
      });
      _bannerKey.currentState?.reload();
    }
  }

  Future<void> _remoteLogout() async {
    if (_loggingOut) return;
    _loggingOut = true;
    try {
      await rgp.TaskNotificationService.cancelAllReminders();
    } catch (_) {}
    await WaveConnectService.instance.stop();
    await DeviceService.clearLocal();
    await DataSyncService.stopRealtimeUpdates();
    try {
      await Supabase.instance.client.auth.signOut(scope: SignOutScope.local);
    } catch (_) {}
    await LocalUserWipe.wipe(clearDevicePrefs: false);
    pinEnabledNotifier.value = false;
    isLockedNotifier.value = false;
    _deviceTimer?.cancel();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const Homepage()),
      (route) => false,
    );
  }

  void _openSubscription() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Subscription()),
    ).then((_) {
      if (mounted) loadUser();
    });
  }

  Rect? _getRectInOverlay(GlobalKey key) {
    final overlayContext = _overlayStackKey.currentContext;
    final targetContext = key.currentContext;

    if (overlayContext == null || targetContext == null) {
      return null;
    }

    final overlayBox = overlayContext.findRenderObject() as RenderBox?;
    final targetBox = targetContext.findRenderObject() as RenderBox?;

    if (overlayBox == null || targetBox == null) {
      return null;
    }

    final globalPosition = targetBox.localToGlobal(Offset.zero);
    final localPosition = overlayBox.globalToLocal(globalPosition);

    return localPosition & targetBox.size;
  }

  Rect? _visualGoalRect(GlobalKey key) {
    final raw = _getRectInOverlay(key);
    if (raw == null) return null;

    const horizontal = 20.0;
    const vertical = 8.0;
    final rect = Rect.fromLTWH(
      raw.left + horizontal,
      raw.top + vertical,
      raw.width - horizontal * 2,
      raw.height - vertical * 2,
    );
    if (rect.width < 10 || rect.height < 10) return null;
    return rect;
  }

  EdgeInsets _goalsListPadding(BuildContext context) {
    final safeBottom = MediaQuery.viewPaddingOf(context).bottom;
    return EdgeInsets.only(bottom: safeBottom + 84);
  }

  Widget _goalSlot({required bool reserve, required Widget child}) {
    if (!reserve) return child;
    return ClipRect(
      child: Align(
        alignment: Alignment.topCenter,
        heightFactor: _slotT.clamp(0.0, 1.0),
        child: child,
      ),
    );
  }

  Future<void> _growGoalSlot() async {
    const frames = 10;
    for (var i = 1; i <= frames; i++) {
      if (!mounted) return;
      setState(() {
        _slotT = Curves.easeOutCubic.transform(i / frames);
      });
      await WidgetsBinding.instance.endOfFrame;
    }
  }

  Future<void> _scrollNewCardIntoView(GlobalKey key) async {
    if (!_goalsScrollController.hasClients) return;
    final cardContext = key.currentContext;
    if (cardContext == null) return;

    final cardBox = cardContext.findRenderObject() as RenderBox?;
    if (cardBox == null || !cardBox.hasSize) return;

    final scrollable = Scrollable.maybeOf(cardContext);
    final viewportBox = scrollable?.context.findRenderObject() as RenderBox?;
    if (viewportBox == null || !viewportBox.hasSize) return;

    final cardTop = cardBox.localToGlobal(Offset.zero).dy + 8;
    final cardBottom = cardTop + (cardBox.size.height - 16);
    final viewTop = viewportBox.localToGlobal(Offset.zero).dy;
    final viewBottom = viewTop + viewportBox.size.height;

    const topClearance = 12.0;
    const bottomClearance = 156.0;
    final safeTop = viewTop + topClearance;
    final safeBottom = viewBottom - bottomClearance;

    var delta = 0.0;
    if (cardBottom > safeBottom) {
      delta = cardBottom - safeBottom;
    } else if (cardTop < safeTop) {
      delta = cardTop - safeTop;
    }
    if (delta.abs() < 1) return;

    final position = _goalsScrollController.position;
    final target = (position.pixels + delta).clamp(
      0.0,
      position.maxScrollExtent,
    );
    if ((target - position.pixels).abs() < 1) return;

    await _goalsScrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 460),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<Rect?> _placeNewCard(GlobalKey key) async {
    if (!mounted) return null;

    await _growGoalSlot();
    if (!mounted || !_goalsScrollController.hasClients) return null;

    await _scrollNewCardIntoView(key);
    if (!mounted) return null;

    await WidgetsBinding.instance.endOfFrame;
    await WidgetsBinding.instance.endOfFrame;
    return _visualGoalRect(key);
  }

  void _openGoalCreationWindow({
    GoalModel? existingRegular,
    MoneyGoalModel? existingMoney,
  }) {
    final topRect = _getRectInOverlay(_addButtonKey);
    final bottomRect = _getRectInOverlay(_bottomNavKey);

    if (topRect == null || bottomRect == null) return;

    _goalExpandProgress.value = 0;
    setState(() {
      _goalStartTopRect = topRect;
      _goalStartBottomRect = bottomRect;
      _editingRegularGoal = existingRegular;
      _editingMoneyGoal = existingMoney;
      _isGoalCreationOpen = true;
      _animateNavSelection = false;
    });
  }

  Future<void> _closeGoalCreationWindow() async {
    if (!mounted) return;

    _goalExpandProgress.value = 0;
    setState(() {
      _isGoalCreationOpen = false;
      _editingRegularGoal = null;
      _editingMoneyGoal = null;
      _animateNavSelection = false;
    });

    await Future<void>.delayed(const Duration(milliseconds: 360));
    if (!mounted) return;

    setState(() {
      _animateNavSelection = true;
    });

    await loadUser();
  }

  void _openAiPanel() {
    if (!_isSubscribed) {
      showSubscriptionBottomSheet(context);
      return;
    }

    final topRect = _getRectInOverlay(_aiButtonKey);
    final bottomRect = _getRectInOverlay(_bottomNavKey);
    if (topRect == null || bottomRect == null) return;

    _goalExpandProgress.value = 0;
    setState(() {
      _aiStartTopRect = topRect;
      _aiStartBottomRect = bottomRect;
      _isAiPanelOpen = true;
      _animateNavSelection = false;
    });
    _markAiTipRead();
    _ensureHomeTipLazy(markRead: true);
  }

  Future<void> _ensureHomeTipLazy({bool markRead = false}) async {
    if (!_isSubscribed) return;
    final scope = _aiTipScopeKey;
    final cached = AiTipService.peek(scope);
    if (cached != null && cached.trim().isNotEmpty) return;

    final locale = Localizations.localeOf(context).languageCode;
    final screen = _aiUiScreen;
    await AiTipService.ensureTip(
      scopeKey: scope,
      fingerprint: '${scope}_v1',
      localeCode: locale,
      contextPayload: {
        'uiScreen': screen,
        'modeHint': screen,
      },
    );
    if (!mounted) return;
    if (markRead && _isAiPanelOpen) _markAiTipRead();
    setState(() {});
  }

  Future<void> _closeAiPanel() async {
    if (!mounted) return;
    _goalExpandProgress.value = 0;
    setState(() {
      _isAiPanelOpen = false;
      _animateNavSelection = false;
    });
    await Future<void>.delayed(const Duration(milliseconds: 360));
    if (!mounted) return;
    setState(() => _animateNavSelection = true);
  }

  Future<Rect?> _onGoalReady(String goalName) async {
    if (!mounted) return null;

    final loadedGoals = await SecureGoalsStorageService.getGoals();
    final loadedMoneyGoals = await SecureMoneyGoalsStorageService.getGoals();

    GoalModel? goal;
    for (final g in loadedGoals.reversed) {
      if (g.name == goalName) {
        goal = g;
        break;
      }
    }
    goal ??= loadedGoals.isNotEmpty ? loadedGoals.last : null;
    if (goal == null) return null;

    return _prepareNewGoalCard(goal, loadedGoals, loadedMoneyGoals);
  }

  Future<Rect?> _prepareNewGoalCard(
    GoalModel goal, [
    List<GoalModel>? loadedGoals,
    List<MoneyGoalModel>? loadedMoneyGoals,
  ]) async {
    if (!mounted) return null;

    setState(() {
      _slotT = 0;
      _animatingGoalId = goal.id;
      goals = loadedGoals ?? goals;
      moneyGoals = loadedMoneyGoals ?? moneyGoals;
      if (!goals.any((g) => g.id == goal.id)) {
        goals = [...goals, goal];
      }
      allGoals = [...goals, ...moneyGoals];
      allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
    });

    return _placeNewCard(_newGoalCardKey);
  }

  Future<Rect?> _onMoneyGoalReady(MoneyGoalModel goal) async {
    if (!mounted) return null;

    final loadedGoals = await SecureGoalsStorageService.getGoals();
    final loadedMoneyGoals = await SecureMoneyGoalsStorageService.getGoals();

    MoneyGoalModel? savedGoal;
    for (final g in loadedMoneyGoals.reversed) {
      if (g.id == goal.id) {
        savedGoal = g;
        break;
      }
    }
    savedGoal ??= loadedMoneyGoals.isNotEmpty ? loadedMoneyGoals.last : null;
    if (savedGoal == null) return null;

    return _prepareNewMoneyGoalCard(savedGoal, loadedGoals, loadedMoneyGoals);
  }

  Future<Rect?> _prepareNewMoneyGoalCard(
    MoneyGoalModel goal, [
    List<GoalModel>? loadedGoals,
    List<MoneyGoalModel>? loadedMoneyGoals,
  ]) async {
    if (!mounted) return null;

    setState(() {
      _slotT = 0;
      _animatingMoneyGoalId = goal.id;
      goals = loadedGoals ?? goals;
      moneyGoals = loadedMoneyGoals ?? moneyGoals;
      if (!moneyGoals.any((g) => g.id == goal.id)) {
        moneyGoals = [...moneyGoals, goal];
      }
      allGoals = [...goals, ...moneyGoals];
      allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
    });

    return _placeNewCard(_newMoneyGoalCardKey);
  }

  void _finishGoalFlight() {
    if (!mounted) return;

    setState(() {
      _animatingGoalId = null;
      _animatingMoneyGoalId = null;
      _slotT = 1;
    });
  }

  Future<void> _togglePinGoal(GoalModel goal) async {
    final updatedGoal = goal.copyWith(pinned: !goal.pinned);

    setState(() {
      int idx = allGoals.indexWhere((g) => g is GoalModel && g.id == goal.id);
      if (idx != -1) {
        allGoals[idx] = updatedGoal;
        allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
      }
    });

    await SecureGoalsStorageService.updateGoal(updatedGoal);
    await DataSyncService.uploadSingleRegularGoal(updatedGoal);
  }

  Future<void> _togglePinMoneyGoal(MoneyGoalModel goal) async {
    final updatedGoal = goal.copyWith(pinned: !goal.pinned);

    setState(() {
      int idx = allGoals.indexWhere(
        (g) => g is MoneyGoalModel && g.id == goal.id,
      );
      if (idx != -1) {
        allGoals[idx] = updatedGoal;
        allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
      }
    });

    await SecureMoneyGoalsStorageService.updateGoal(updatedGoal);
    await DataSyncService.uploadSingleMoneyGoal(updatedGoal);
  }

  Future<void> _reloadGoalsFromLocal() async {
    final results = await Future.wait([
      SecureGoalsStorageService.getGoals(),
      SecureMoneyGoalsStorageService.getGoals(),
      SecureStorageService.getAvatarBytes(),
      SecureStorageService.getName(),
      SecureStorageService.getMail(),
    ]);
    if (!mounted) return;
    final loadedGoals = results[0] as List<GoalModel>;
    final loadedMoneyGoals = results[1] as List<MoneyGoalModel>;
    final bytes = results[2] as Uint8List?;
    final loadedName = results[3] as String?;
    final loadedMail = results[4] as String?;
    if (loadedName != null && loadedName.trim().isNotEmpty) {
      usrnm = loadedName;
    }
    if (loadedMail != null && loadedMail.trim().isNotEmpty) {
      ml = loadedMail;
    }
    goals = loadedGoals;
    moneyGoals = loadedMoneyGoals;
    allGoals = [...loadedGoals, ...loadedMoneyGoals];
    allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
    if (bytes != null) {
      final changed = profileImageBytes == null ||
          profileImageBytes!.length != bytes.length;
      profileImageBytes = bytes;
      if (changed) avatarKey = UniqueKey();
    }
    if (currentPageIndex == 0 || currentPageIndex == 3) {
      setState(() {});
    }
  }

  void _runBackgroundSync() {
    unawaited(_reloadGoalsFromLocal());

    void refreshWhenIdle() {
      if (!mounted) return;
      unawaited(_reloadGoalsFromLocal());
    }

    if (DataSyncService.isSyncing.value) {
      void listener() {
        if (!DataSyncService.isSyncing.value) {
          DataSyncService.isSyncing.removeListener(listener);
          refreshWhenIdle();
        }
      }
      DataSyncService.isSyncing.addListener(listener);
      return;
    }

    DataSyncService.syncUpThenDown()
        .then((_) => refreshWhenIdle())
        .catchError((e) {
          print('Background synchronization error: $e');
        });
  }

  Future<void> loadUser({bool includeRemote = true}) async {
    final local = await Future.wait([
      SecureWaveAgentStorageService.getProfile(),
      SecureStorageService.getName(),
      SecureStorageService.getMail(),
      SecureStorageService.getAvatarBytes(),
      SecureGoalsStorageService.getGoals(),
      SecureMoneyGoalsStorageService.getGoals(),
      SecureStorageService.isSubscribed(),
    ]);
    if (!mounted) return;

    final name = local[1] as String?;
    final mail = local[2] as String?;
    final avatarBytes = local[3] as Uint8List?;
    final loadedGoals = local[4] as List<GoalModel>;
    final loadedMoneyGoals = local[5] as List<MoneyGoalModel>;
    var serverSubscribed = local[6] as bool;
    var subExpiry = _subExpiry;

    if (avatarBytes != null) {
      await MemoryImage(avatarBytes).evict();
    }
    if (!mounted) return;

    setState(() {
      usrnm = name ?? '';
      ml = mail ?? '';
      _isSubscribed = serverSubscribed;
      waveServerSubscribed = serverSubscribed;
      if (!serverSubscribed && currentPageIndex == 2) currentPageIndex = 0;
      profileImageBytes = avatarBytes;
      avatarKey = UniqueKey();
      goals = loadedGoals;
      moneyGoals = loadedMoneyGoals;
      allGoals = [...loadedGoals, ...loadedMoneyGoals];
      allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
    });
    _bannerKey.currentState?.reload();

    if (_isSubscribed) unawaited(_ensureHomeTipLazy());

    if (!includeRemote) return;

    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) return;
    try {
      final profileData = await Supabase.instance.client
          .from('profiles')
          .select('is_subscribed, subscription_expiry')
          .eq('id', userId)
          .maybeSingle();

      serverSubscribed =
          profileData != null && (profileData['is_subscribed'] ?? false);
      final expiryStr = profileData?['subscription_expiry'] as String?;
      subExpiry = expiryStr == null
          ? null
          : DateTime.tryParse(expiryStr)?.toLocal();
      if (serverSubscribed && expiryStr != null) {
        final expiry = DateTime.tryParse(expiryStr);
        if (expiry != null && expiry.isBefore(DateTime.now())) {
          serverSubscribed = false;
          await Supabase.instance.client
              .from('profiles')
              .update({'is_subscribed': false})
              .eq('id', userId);
        }
      }

      await SecureStorageService.setSubscribed(serverSubscribed);
      if (!mounted) return;
      if (_isSubscribed == serverSubscribed && _subExpiry == subExpiry) return;
      setState(() {
        _isSubscribed = serverSubscribed;
        _subExpiry = subExpiry;
        waveServerSubscribed = serverSubscribed;
        if (!serverSubscribed && currentPageIndex == 2) currentPageIndex = 0;
      });
      if (serverSubscribed) unawaited(_ensureHomeTipLazy());
    } catch (e) {
      print('[Homepage Sub Sync Error] $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      key: _overlayStackKey,
      fit: StackFit.expand,
      children: [
        Scaffold(
          extendBody: true,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            automaticallyImplyLeading: false,
            centerTitle: false,
            toolbarHeight: 100,
            title: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                layoutBuilder: (currentChild, previousChildren) {
                  return Stack(
                    alignment: Alignment.centerLeft,
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      for (final child in previousChildren)
                        Positioned(
                          left: 0,
                          top: 0,
                          bottom: 0,
                          child: IgnorePointer(child: child),
                        ),
                      if (currentChild != null) currentChild,
                    ],
                  );
                },
                transitionBuilder: (child, animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: Row(
                  key: ValueKey('title_$currentPageIndex'),
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      currentPageIndex == 0
                          ? S.of(context).goals
                          : currentPageIndex == 1
                          ? S.of(context).planner
                          : currentPageIndex == 2
                          ? S.of(context).statistics
                          : S.of(context).profile,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Nunito',
                        fontVariations: [
                          FontVariation('wdth', 115),
                          FontVariation('wght', 750),
                        ],
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (currentPageIndex == 3 && _isSubscribed) ...[
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          SubscriptionIsland.show(
                            context,
                            onFinished: () {
                              if (context.mounted) {
                                loadUser();
                              }
                            },
                          );
                        },
                        behavior: HitTestBehavior.opaque,
                        child: const Padding(
                          padding:
                              EdgeInsets.only(left: 2, right: 4, bottom: 2),
                          child: Text(
                            '+',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontVariations: [
                                FontVariation('wdth', 115),
                                FontVariation('wght', 750),
                              ],
                              fontSize: 25,
                              height: 1.0,
                              color: Color.fromARGB(255, 0, 110, 200),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            actions: currentPageIndex == 2
                ? [
                    Padding(
                        padding: EdgeInsets.only(
                          right: (!kIsWeb && Platform.isLinux) ? 8 : 6,
                        ),
                        child: Center(
                          child: Opacity(
                            opacity: _isAiPanelOpen ? 0 : 1,
                            child: KeyedSubtree(
                              key: _aiButtonKey,
                              child: ValueListenableBuilder<WaveAgentProfile>(
                                valueListenable:
                                    SecureWaveAgentStorageService.notifier,
                                builder: (context, agentProfile, _) {
                                  return _buildGlassButton(
                                    context: context,
                                    onPressed: _openAiPanel,
                                    child: WaveAgentSleepingBadge(
                                      agentColor: agentProfile.color,
                                      agentName: agentProfile.name,
                                      size: 36,
                                      hasAlert: _aiHasTipAlert,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    Padding(
                      padding: EdgeInsets.only(
                        right: (!kIsWeb && Platform.isLinux) ? 22 : 20,
                      ),
                      child: Theme(
                        data: Theme.of(context).copyWith(
                          highlightColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          dividerColor: Colors.transparent,
                        ),
                        child: PopupMenuButton<TimePeriod>(
                          tooltip: '',
                          offset: const Offset(0, 40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          color: Theme.of(context).cardColor,
                          elevation: 8,
                          shadowColor: Colors.black.withValues(alpha: 0.12),
                          surfaceTintColor: Colors.transparent,
                          onSelected: (TimePeriod value) {
                            setState(() => selectedPeriod = value);
                          },
                          itemBuilder: (context) {
                            return TimePeriod.values.map((period) {
                              final selected = period == selectedPeriod;
                              return PopupMenuItem<TimePeriod>(
                                value: period,
                                height: 44,
                                child: Text(
                                  _getPeriodLabel(period),
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: selected
                                        ? FontWeight.w800
                                        : FontWeight.w600,
                                    color: selected
                                        ? const Color.fromARGB(255, 0, 110, 200)
                                        : const Color.fromARGB(
                                            255, 110, 110, 110),
                                  ),
                                ),
                              );
                            }).toList();
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _getPeriodLabel(selectedPeriod),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 110, 110, 110),
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.unfold_more_rounded,
                                color: Color.fromARGB(255, 110, 110, 110),
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ]
                : (currentPageIndex == 0 || currentPageIndex == 1)
                ? [
                    Padding(
                        padding: EdgeInsets.only(
                          right: (!kIsWeb && Platform.isLinux) ? 8 : 6,
                        ),
                        child: Center(
                          child: Opacity(
                            opacity: _isAiPanelOpen ? 0 : 1,
                            child: KeyedSubtree(
                              key: _aiButtonKey,
                              child: ValueListenableBuilder<WaveAgentProfile>(
                                valueListenable:
                                    SecureWaveAgentStorageService.notifier,
                                builder: (context, agentProfile, _) {
                                  return _buildGlassButton(
                                    context: context,
                                    onPressed: _openAiPanel,
                                    child: WaveAgentSleepingBadge(
                                      agentColor: agentProfile.color,
                                      agentName: agentProfile.name,
                                      size: 36,
                                      hasAlert: _aiHasTipAlert,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    Padding(
                      padding: EdgeInsets.only(
                        right: (!kIsWeb && Platform.isLinux) ? 22 : 15,
                      ),
                      child: Center(
                        child: Opacity(
                          opacity: _isGoalCreationOpen ? 0 : 1,
                          child: KeyedSubtree(
                            key: _addButtonKey,
                            child: _buildGlassButton(
                              context: context,
                              onPressed: () async {
                                if (currentPageIndex == 0) {
                                  final bool goalLimitReached =
                                      await isGoalLimitReached();

                                  if (goalLimitReached) {
                                    if (!context.mounted) return;
                                    showSubscriptionBottomSheet(context);
                                    return;
                                  }

                                  _openGoalCreationWindow();
                                } else if (currentPageIndex == 1) {
                                  _plannerKey.currentState?.openAddTaskSheet();
                                }
                              },
                              child: const Icon(Icons.add, size: 26),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ]
                : null,
          ),
          bottomNavigationBar: ValueListenableBuilder<double>(
            valueListenable: _goalExpandProgress,
            builder: (context, expand, _) {
              final panelHeight = lerpDouble(
                68,
                kGoalCreationExpandedBottomHeight,
                expand,
              )!;
              final bottomInset = MediaQuery.of(context).padding.bottom;
              return SizedBox(height: panelHeight + 16 + bottomInset);
            },
          ),
          body: _LazyIndexedStack(
            index: currentPageIndex.clamp(0, 3),
            children: [
                RefreshIndicator(
                  onRefresh: loadUser,
                  child: Column(
                    children: [
                      HomeBanner(
                        key: _bannerKey,
                        isSubscribed: _isSubscribed,
                        subscriptionExpiry: _subExpiry,
                        onOpenSubscription: _openSubscription,
                      ),
                      Expanded(
                        child: allGoals.isEmpty
                            ? ListView(
                                padding: _goalsListPadding(context),
                                children: [
                                  SizedBox(
                                    height:
                                        MediaQuery.of(context).size.height *
                                        0.7,
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            S.of(context).hr,
                                            style: const TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: Color.fromARGB(
                                                255,
                                                110,
                                                110,
                                                110,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : ListView.builder(
                                controller: _goalsScrollController,
                                padding: _goalsListPadding(context),
                                itemCount: allGoals.length,
                                itemBuilder: (context, index) {
                                  final item = allGoals[index];
                                  if (item is GoalModel) {
                                    final goal = item;
                                    final isDone = goal.progress >= 1.0;
                                    return _goalSlot(
                                      reserve: goal.id == _animatingGoalId,
                                      child: Opacity(
                                        opacity: goal.id == _animatingGoalId
                                            ? 0
                                            : 1,
                                        child: Container(
                                          key: goal.id == _animatingGoalId
                                              ? _newGoalCardKey
                                              : null,
                                          margin: const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              34,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Theme.of(
                                                  context,
                                                ).shadowColor,
                                                blurRadius: 10,
                                                offset: const Offset(0, 5),
                                              ),
                                            ],
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              34,
                                            ),
                                            child: Dismissible(
                                              key: Key('goal_${goal.id}'),
                                              direction:
                                                  DismissDirection.endToStart,
                                              onDismissed: (_) async {
                                                try {
                                                  final goalTasks =
                                                      await SecureGoalsStorageService.getGoalTasks(
                                                        goal.id,
                                                      );
                                                  await cancelTaskReminders(
                                                    goalTasks.map((t) => t.id),
                                                  );
                                                } catch (_) {}
                                                await SecureGoalsStorageService.deleteGoal(
                                                  goal.id,
                                                );
                                                await loadUser();
                                              },
                                              background: Container(
                                                color: Colors.red,
                                                alignment:
                                                    Alignment.centerRight,
                                                padding: const EdgeInsets.only(
                                                  right: 28,
                                                ),
                                                child: const Icon(
                                                  Icons.delete_outline,
                                                  color: Colors.white,
                                                  size: 28,
                                                ),
                                              ),
                                              child: GestureDetector(
                                                onLongPressStart: (details) async {
                                                  final selected = await showWaveMenu(
                                                    context: context,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            34,
                                                          ),
                                                    ),
                                                    position:
                                                        RelativeRect.fromLTRB(
                                                          details
                                                              .globalPosition
                                                              .dx,
                                                          details
                                                              .globalPosition
                                                              .dy,
                                                          details
                                                              .globalPosition
                                                              .dx,
                                                          details
                                                              .globalPosition
                                                              .dy,
                                                        ),
                                                    items: [
                                                      PopupMenuItem(
                                                        value: 'pin',
                                                        child: Text(
                                                          goal.pinned
                                                              ? S
                                                                    .of(context)
                                                                    .otkrp
                                                              : S
                                                                    .of(context)
                                                                    .zakrp,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                              ),
                                                        ),
                                                      ),
                                                      PopupMenuItem(
                                                        value: 'edit',
                                                        child: Text(
                                                          S.of(context).izmen,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                              ),
                                                        ),
                                                      ),
                                                      PopupMenuItem(
                                                        value: 'share',
                                                        child: Text(
                                                          S.of(context).pod,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  );

                                                  if (selected == 'pin') {
                                                    await _togglePinGoal(goal);
                                                  }

                                                  if (selected == 'edit') {
                                                    _openGoalCreationWindow(
                                                      existingRegular: goal,
                                                    );
                                                  }
                                                  if (selected == 'share') {
                                                    await shareWaveText(
                                                      '${S.of(context).sg} ${goal.name}\n'
                                                      '${S.of(context).sp} ${(goal.progress * 100).toStringAsFixed(0)}%\n'
                                                      '${S.of(context).sd} ${goal.date}',
                                                    );
                                                  }
                                                },
                                                onTap: () async {
                                                  await Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          RegularGoalPage(
                                                            goal: goal,
                                                          ),
                                                    ),
                                                  );
                                                  loadUser();
                                                },
                                                child: Container(
                                                  constraints:
                                                      const BoxConstraints(
                                                        minHeight: 100,
                                                      ),
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: 25,
                                                        right: 10,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: Theme.of(
                                                      context,
                                                    ).cardColor,
                                                  ),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Text(
                                                                  goal.emoji,
                                                                  style:
                                                                      const TextStyle(
                                                                        fontSize:
                                                                            17,
                                                                      ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      Flexible(
                                                                        child: Text(
                                                                          goal.name,
                                                                          maxLines:
                                                                              1,
                                                                          overflow:
                                                                              TextOverflow.ellipsis,
                                                                          style: TextStyle(
                                                                            fontSize:
                                                                                17,
                                                                            decoration:
                                                                                isDone
                                                                                ? TextDecoration.lineThrough
                                                                                : TextDecoration.none,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      if (goal
                                                                          .pinned)
                                                                        const Padding(
                                                                          padding: EdgeInsets.only(
                                                                            left:
                                                                                3,
                                                                          ),
                                                                          child: Icon(
                                                                            Icons.push_pin,
                                                                            size:
                                                                                15,
                                                                            color:
                                                                                Colors.grey,
                                                                          ),
                                                                        ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            const SizedBox(
                                                              height: 10,
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets.only(
                                                                    right: 20,
                                                                  ),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      20,
                                                                    ),
                                                                child: LinearProgressIndicator(
                                                                  value: goal
                                                                      .progress,
                                                                  minHeight: 6,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .grey
                                                                          .withOpacity(
                                                                            0.2,
                                                                          ),
                                                                  valueColor:
                                                                      const AlwaysStoppedAnimation<
                                                                        Color
                                                                      >(
                                                                        Colors
                                                                            .blue,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              height: 10,
                                                            ),
                                                            Row(
                                                              children: [
                                                                Text(
                                                                  '${(goal.progress * 100).toStringAsFixed(0)}%',
                                                                  style: const TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    color:
                                                                        Color.fromARGB(
                                                                          255,
                                                                          110,
                                                                          110,
                                                                          110,
                                                                        ),
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                const Text(
                                                                  "•",
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    color:
                                                                        Color.fromARGB(
                                                                          255,
                                                                          110,
                                                                          110,
                                                                          110,
                                                                        ),
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Text(
                                                                  S
                                                                      .of(
                                                                        context,
                                                                      )
                                                                      .dd,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    color:
                                                                        _isDateExpired(
                                                                          goal.date,
                                                                        )
                                                                        ? Colors
                                                                              .red
                                                                        : const Color.fromARGB(
                                                                            255,
                                                                            110,
                                                                            110,
                                                                            110,
                                                                          ),
                                                                  ),
                                                                ),
                                                                Text(
                                                                  goal.date,
                                                                  maxLines: 1,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    color:
                                                                        _isDateExpired(
                                                                          goal.date,
                                                                        )
                                                                        ? Colors
                                                                              .red
                                                                        : const Color.fromARGB(
                                                                            255,
                                                                            110,
                                                                            110,
                                                                            110,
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
                                                        decoration:
                                                            inset.BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: Theme.of(
                                                                context,
                                                              ).cardColor,
                                                              boxShadow: [
                                                                inset.BoxShadow(
                                                                  color: Theme.of(
                                                                    context,
                                                                  ).shadowColor,
                                                                  blurRadius: 6,
                                                                  offset:
                                                                      const Offset(
                                                                        0,
                                                                        3,
                                                                      ),
                                                                  inset: true,
                                                                ),
                                                              ],
                                                            ),
                                                        child: const Center(
                                                          child: Text(
                                                            '>',
                                                            style: TextStyle(
                                                              fontSize: 24,
                                                            ),
                                                          ),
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
                                    );
                                  } else if (item is MoneyGoalModel) {
                                    final moneyGoal = item;
                                    final isDone = moneyGoal.progress >= 1.0;
                                    return _goalSlot(
                                      reserve:
                                          moneyGoal.id == _animatingMoneyGoalId,
                                      child: Opacity(
                                        opacity:
                                            moneyGoal.id ==
                                                _animatingMoneyGoalId
                                            ? 0
                                            : 1,
                                        child: Container(
                                          key:
                                              moneyGoal.id ==
                                                  _animatingMoneyGoalId
                                              ? _newMoneyGoalCardKey
                                              : null,
                                          margin: const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              34,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Theme.of(
                                                  context,
                                                ).shadowColor,
                                                blurRadius: 10,
                                                offset: const Offset(0, 5),
                                              ),
                                            ],
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              34,
                                            ),
                                            child: Dismissible(
                                              key: Key('money_${moneyGoal.id}'),
                                              direction:
                                                  DismissDirection.endToStart,
                                              onDismissed: (_) async {
                                                await SecureMoneyGoalsStorageService.deleteGoal(
                                                  moneyGoal.id,
                                                );
                                                await loadUser();
                                              },
                                              background: Container(
                                                color: Colors.red,
                                                alignment:
                                                    Alignment.centerRight,
                                                padding: const EdgeInsets.only(
                                                  right: 28,
                                                ),
                                                child: const Icon(
                                                  Icons.delete_outline,
                                                  color: Colors.white,
                                                  size: 28,
                                                ),
                                              ),
                                              child: GestureDetector(
                                                onLongPressStart: (details) async {
                                                  final selected = await showWaveMenu(
                                                    context: context,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            34,
                                                          ),
                                                    ),
                                                    position:
                                                        RelativeRect.fromLTRB(
                                                          details
                                                              .globalPosition
                                                              .dx,
                                                          details
                                                              .globalPosition
                                                              .dy,
                                                          details
                                                              .globalPosition
                                                              .dx,
                                                          details
                                                              .globalPosition
                                                              .dy,
                                                        ),
                                                    items: [
                                                      PopupMenuItem(
                                                        value: 'pin',
                                                        child: Text(
                                                          moneyGoal.pinned
                                                              ? S
                                                                    .of(context)
                                                                    .otkrp
                                                              : S
                                                                    .of(context)
                                                                    .zakrp,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                              ),
                                                        ),
                                                      ),
                                                      PopupMenuItem(
                                                        value: 'edit',
                                                        child: Text(
                                                          S.of(context).izmen,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                              ),
                                                        ),
                                                      ),
                                                      PopupMenuItem(
                                                        value: 'share',
                                                        child: Text(
                                                          S.of(context).pod,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  );

                                                  if (selected == 'pin') {
                                                    await _togglePinMoneyGoal(
                                                      moneyGoal,
                                                    );
                                                  }

                                                  if (selected == 'edit') {
                                                    _openGoalCreationWindow(
                                                      existingMoney: moneyGoal,
                                                    );
                                                  }
                                                  if (selected == 'share') {
                                                    await shareWaveText(
                                                      '${S.of(context).smg} ${moneyGoal.currency}${formatAmount(moneyGoal.targetAmount)}\n'
                                                      '${S.of(context).sumg} ${moneyGoal.currency}${formatAmount(moneyGoal.currentAmount)}\n'
                                                      '${S.of(context).sp} ${(moneyGoal.progress * 100).toStringAsFixed(0)}%\n'
                                                      '${S.of(context).sd} ${moneyGoal.targetDate}',
                                                    );
                                                  }
                                                },
                                                onTap: () async {
                                                  await Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          MoneyGoalPage(
                                                            goal: moneyGoal,
                                                          ),
                                                    ),
                                                  );
                                                  loadUser();
                                                },
                                                child: Container(
                                                  constraints:
                                                      const BoxConstraints(
                                                        minHeight: 100,
                                                      ),
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: 25,
                                                        right: 10,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: Theme.of(
                                                      context,
                                                    ).cardColor,
                                                  ),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                const Text(
                                                                  '💰',
                                                                  style:
                                                                      TextStyle(
                                                                        fontSize:
                                                                            17,
                                                                      ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Text(
                                                                  S
                                                                      .of(
                                                                        context,
                                                                      )
                                                                      .nak,
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        17,
                                                                    decoration:
                                                                        isDone
                                                                        ? TextDecoration
                                                                              .lineThrough
                                                                        : TextDecoration
                                                                              .none,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  child: Row(
                                                                    children: [
                                                                      Expanded(
                                                                        child: Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children: [
                                                                            Flexible(
                                                                              child: Text(
                                                                                '${moneyGoal.currency}${formatAmount(moneyGoal.targetAmount)}',
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: TextStyle(
                                                                                  fontSize: 17,
                                                                                  decoration: isDone
                                                                                      ? TextDecoration.lineThrough
                                                                                      : TextDecoration.none,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            if (moneyGoal.pinned)
                                                                              const Padding(
                                                                                padding: EdgeInsets.only(
                                                                                  left: 3,
                                                                                ),
                                                                                child: Icon(
                                                                                  Icons.push_pin,
                                                                                  size: 15,
                                                                                  color: Colors.grey,
                                                                                ),
                                                                              ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            const SizedBox(
                                                              height: 10,
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets.only(
                                                                    right: 20,
                                                                  ),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      20,
                                                                    ),
                                                                child: LinearProgressIndicator(
                                                                  value: moneyGoal
                                                                      .progress,
                                                                  minHeight: 6,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .grey
                                                                          .withOpacity(
                                                                            0.2,
                                                                          ),
                                                                  valueColor:
                                                                      const AlwaysStoppedAnimation<
                                                                        Color
                                                                      >(
                                                                        Colors
                                                                            .blue,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              height: 10,
                                                            ),
                                                            Row(
                                                              children: [
                                                                Text(
                                                                  '${(moneyGoal.progress * 100).toStringAsFixed(0)}%',
                                                                  style: const TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    color:
                                                                        Color.fromARGB(
                                                                          255,
                                                                          110,
                                                                          110,
                                                                          110,
                                                                        ),
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                const Text(
                                                                  "•",
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    color:
                                                                        Color.fromARGB(
                                                                          255,
                                                                          110,
                                                                          110,
                                                                          110,
                                                                        ),
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Text(
                                                                  S
                                                                      .of(
                                                                        context,
                                                                      )
                                                                      .dd,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    color:
                                                                        _isDateExpired(
                                                                          moneyGoal
                                                                              .targetDate,
                                                                        )
                                                                        ? Colors
                                                                              .red
                                                                        : const Color.fromARGB(
                                                                            255,
                                                                            110,
                                                                            110,
                                                                            110,
                                                                          ),
                                                                  ),
                                                                ),
                                                                Text(
                                                                  moneyGoal
                                                                      .targetDate,
                                                                  maxLines: 1,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    color:
                                                                        _isDateExpired(
                                                                          moneyGoal
                                                                              .targetDate,
                                                                        )
                                                                        ? Colors
                                                                              .red
                                                                        : const Color.fromARGB(
                                                                            255,
                                                                            110,
                                                                            110,
                                                                            110,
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
                                                        decoration:
                                                            inset.BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: Theme.of(
                                                                context,
                                                              ).cardColor,
                                                              boxShadow: [
                                                                inset.BoxShadow(
                                                                  color: Theme.of(
                                                                    context,
                                                                  ).shadowColor,
                                                                  blurRadius: 6,
                                                                  offset:
                                                                      const Offset(
                                                                        0,
                                                                        3,
                                                                      ),
                                                                  inset: true,
                                                                ),
                                                              ],
                                                            ),
                                                        child: const Center(
                                                          child: Text(
                                                            '>',
                                                            style: TextStyle(
                                                              fontSize: 24,
                                                            ),
                                                          ),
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
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                      ),
                    ],
                  ),
                ),

                PlannerPage(key: _plannerKey),

                StatisticsPage(selectedPeriod: selectedPeriod),

                Stack(
                  children: [
                    RefreshIndicator(
                      onRefresh: loadUser,
                      child: ListView(
                        children: [
                          Container(
                            constraints: const BoxConstraints(minHeight: 100),
                            margin: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            padding: const EdgeInsets.only(
                              left: 15,
                              right: 10,
                            ),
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
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const ProfilePage(),
                                      ),
                                    );
                                    if (context.mounted) loadUser();
                                  },
                                  child: Container(
                                    key: avatarKey,
                                    width: 70,
                                    height: 70,
                                    decoration: inset.BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Theme.of(context).cardColor,
                                      image: profileImageBytes != null
                                          ? DecorationImage(
                                              image: MemoryImage(
                                                profileImageBytes!,
                                              ),
                                              fit: BoxFit.cover,
                                            )
                                          : null,
                                      boxShadow: [
                                        inset.BoxShadow(
                                          color:
                                              Theme.of(context).shadowColor,
                                          blurRadius: 6,
                                          offset: const Offset(0, 3),
                                          inset: true,
                                        ),
                                      ],
                                    ),
                                    child: profileImageBytes == null
                                        ? const Icon(
                                            Icons.person,
                                            size: 30,
                                            color: Color.fromARGB(
                                              255,
                                              110,
                                              110,
                                              110,
                                            ),
                                          )
                                        : null,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                if (Supabase.instance.client.auth.currentUser ==
                                    null)
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      child: Material(
                                        color: isDark
                                            ? Colors.white
                                            : Colors.black,
                                        borderRadius:
                                            BorderRadius.circular(34),
                                        child: InkWell(
                                          borderRadius:
                                              BorderRadius.circular(34),
                                          onTap: () async {
                                            final ok = await Navigator.of(
                                                    context)
                                                .push<bool>(
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const AuthPage(
                                                  allowDismiss: true,
                                                ),
                                              ),
                                            );
                                            if (!mounted) return;
                                            if (ok == true) {
                                              await loadUser();
                                              unawaited(
                                                DataSyncService.syncUpThenDown()
                                                    .then((_) {
                                                  if (mounted) {
                                                    unawaited(
                                                      _reloadGoalsFromLocal(),
                                                    );
                                                  }
                                                }),
                                              );
                                            }
                                          },
                                          child: SizedBox(
                                            height: 48,
                                            child: Center(
                                              child: Text(
                                                S.of(context).vti,
                                                style: TextStyle(
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.w600,
                                                  color: isDark
                                                      ? Colors.black
                                                      : Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                else ...[
                                  Expanded(
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () async {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const ProfilePage(),
                                          ),
                                        );
                                        if (context.mounted) loadUser();
                                      },
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            usrnm.isEmpty
                                                ? S.of(context).nnm
                                                : usrnm,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            ml.isEmpty
                                                ? S.of(context).nml
                                                : ml,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 17,
                                              color: Color.fromARGB(
                                                255,
                                                110,
                                                110,
                                                110,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const ProfilePage(),
                                        ),
                                      );
                                      if (context.mounted) loadUser();
                                    },
                                    child: Container(
                                      width: 48,
                                      height: 48,
                                      decoration: inset.BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Theme.of(context).cardColor,
                                        boxShadow: [
                                          inset.BoxShadow(
                                            color: Theme.of(context)
                                                .shadowColor,
                                            blurRadius: 6,
                                            offset: const Offset(0, 3),
                                            inset: true,
                                          ),
                                        ],
                                      ),
                                      child: const Center(
                                        child: Text(
                                          '>',
                                          style: TextStyle(fontSize: 24),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SettingsApp(),
                                ),
                              );
                            },
                            child: Container(
                              constraints: const BoxConstraints(minHeight: 50),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              padding: const EdgeInsets.only(
                                left: 15,
                                right: 5,
                              ),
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
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    isDark
                                        ? 'assets/icons/sectionicons/black/appsettingsblack.png'
                                        : 'assets/icons/sectionicons/white/appsettingswhite.png',
                                    width: 30,
                                    height: 30,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      S.of(context).sttapp,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                  const Icon(Icons.chevron_right),
                                ],
                              ),
                            ),
                          ),

                          GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Subscription(),
                                  ),
                                ).then((_) {
                                  loadUser();
                                });
                              },
                              child: Container(
                                constraints: const BoxConstraints(
                                  minHeight: 50,
                                ),
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  right: 5,
                                ),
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
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      isDark
                                          ? 'assets/icons/sectionicons/black/subscribtionblack.png'
                                          : 'assets/icons/sectionicons/white/subscribtionwhite.png',
                                      width: 30,
                                      height: 30,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        S.of(context).sub,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 18),
                                      ),
                                    ),
                                    const Icon(Icons.chevron_right),
                                  ],
                                ),
                              ),
                            ),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const DevicesPage(),
                                ),
                              ).then((_) {
                                _bannerKey.currentState?.reload();
                              });
                            },
                            child: Container(
                              constraints: const BoxConstraints(minHeight: 50),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              padding: const EdgeInsets.only(
                                left: 15,
                                right: 5,
                              ),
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
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    isDark
                                        ? 'assets/icons/sectionicons/black/devicesblack.png'
                                        : 'assets/icons/sectionicons/white/deviceswhite.png',
                                    width: 30,
                                    height: 30,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      S.of(context).devTitle,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                  const Icon(Icons.chevron_right),
                                ],
                              ),
                            ),
                          ),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const HelpForm(),
                                ),
                              );
                            },
                            child: Container(
                              constraints: const BoxConstraints(minHeight: 50),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              padding: const EdgeInsets.only(
                                left: 15,
                                right: 5,
                              ),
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
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    isDark
                                        ? 'assets/icons/sectionicons/black/helpblack.png'
                                        : 'assets/icons/sectionicons/white/helpwhite.png',
                                    width: 30,
                                    height: 30,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      S.of(context).hlp,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                  const Icon(Icons.chevron_right),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 20,
                      bottom: 120,
                      child: ValueListenableBuilder<bool>(
                        valueListenable: DataSyncService.isSyncing,
                        builder: (context, isSyncing, child) {
                          final badge = InkWell(
                            onTap: () => _showEncryptionInfo(context),
                            borderRadius: BorderRadius.circular(34),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 12,
                              ),
                              decoration: inset.BoxDecoration(
                                color: isDark
                                    ? const Color.fromARGB(
                                        255,
                                        230,
                                        230,
                                        230,
                                      ).withOpacity(kIsWeb ? 0.88 : 0.2)
                                    : const Color.fromARGB(
                                        255,
                                        230,
                                        230,
                                        230,
                                      ).withOpacity(kIsWeb ? 0.92 : 0.5),
                                borderRadius: BorderRadius.circular(34),
                                boxShadow: [
                                  inset.BoxShadow(
                                    color: Theme.of(context).shadowColor,
                                    blurRadius: 6,
                                    offset: const Offset(0, 3),
                                    inset: true,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.lock_rounded,
                                    color: Color.fromARGB(
                                      255,
                                      110,
                                      110,
                                      110,
                                    ),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 10),
                                  isSyncing
                                      ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              Color.fromARGB(
                                                255,
                                                110,
                                                110,
                                                110,
                                              ),
                                            ),
                                          ),
                                        )
                                      : const Icon(
                                          Icons.cloud_done_rounded,
                                          color: Color.fromARGB(
                                            255,
                                            110,
                                            110,
                                            110,
                                          ),
                                          size: 20,
                                        ),
                                ],
                              ),
                            ),
                          );
                          if (kIsWeb) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(34),
                              child: badge,
                            );
                          }
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(34),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(
                                sigmaX: 12,
                                sigmaY: 12,
                              ),
                              child: badge,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),

        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: ValueListenableBuilder<double>(
            valueListenable: _goalExpandProgress,
            builder: (context, expand, _) {
              final navOpacity = Curves.easeOutCubic
                  .transform(((0.42 - expand) / 0.42).clamp(0.0, 1.0));
              final settled = !_isGoalCreationOpen &&
                  !_isAiPanelOpen &&
                  expand < 0.01 &&
                  navOpacity > 0.99;
              return Opacity(
                opacity: navOpacity,
                child: IgnorePointer(
                  ignoring: navOpacity < 0.08,
                  child: LiquidGlassNavBar(
                    panelKey: _bottomNavKey,
                    expandProgress: expand,
                    contentOpacity: navOpacity,
                    animateSelection: _animateNavSelection && settled,
                    selectedIndex: currentPageIndex.clamp(0, 3),
                    onDestinationSelected: (navIndex) async {
                      if (navIndex == 2 && !_isSubscribed) {
                        showSubscriptionBottomSheet(context);
                        return;
                      }

                      setState(() => currentPageIndex = navIndex);
                      if (navIndex == 0 || navIndex == 3) {
                        unawaited(_reloadGoalsFromLocal());
                      }
                    },
                    items: [
                      LiquidGlassItem(
                        offIcon: 'assets/icons/pageicons/off/goalspage.png',
                        onIcon: 'assets/icons/pageicons/on/goalspage.png',
                        label: S.of(context).pn1,
                      ),
                      LiquidGlassItem(
                        offIcon: 'assets/icons/pageicons/off/plannerpage.png',
                        onIcon: 'assets/icons/pageicons/on/plannerpage.png',
                        label: S.of(context).planner,
                      ),
                      LiquidGlassItem(
                        offIcon:
                            'assets/icons/pageicons/off/statisticspage.png',
                        onIcon:
                            'assets/icons/pageicons/on/statisticspage.png',
                        label: S.of(context).statistics,
                      ),
                      LiquidGlassItem(
                        offIcon: 'assets/icons/pageicons/off/profilepage.png',
                        onIcon: 'assets/icons/pageicons/on/profilepage.png',
                        label: S.of(context).profile,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        if (_isGoalCreationOpen &&
            _goalStartTopRect != null &&
            _goalStartBottomRect != null)
          GoalCreationOverlay(
            startTopRect: _goalStartTopRect!,
            startBottomRect: _goalStartBottomRect!,
            onClose: _closeGoalCreationWindow,
            expandProgress: _goalExpandProgress,
            onGoalReady: _onGoalReady,
            onGoalSaved: _prepareNewGoalCard,
            onMoneyGoalReady: _onMoneyGoalReady,
            onFlightFinished: _finishGoalFlight,
            existingRegularGoal: _editingRegularGoal,
            existingMoneyGoal: _editingMoneyGoal,
          ),

        if (_isAiPanelOpen &&
            _aiStartTopRect != null &&
            _aiStartBottomRect != null)
          AiPanelsOverlay(
            startTopRect: _aiStartTopRect!,
            startBottomRect: _aiStartBottomRect!,
            expandProgress: _goalExpandProgress,
            onClose: _closeAiPanel,
            uiScreen: _aiUiScreen,
            seedTip: _aiSeedTip,
          ),
      ],
    );
  }

  void _showEncryptionInfo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
      ),
      backgroundColor: Theme.of(context).cardColor,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.lock_rounded,
                    color: Colors.greenAccent,
                    size: 26,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    S.of(context).danzah,
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                S.of(context).opiszah,
                style: const TextStyle(
                  color: Color.fromARGB(255, 110, 110, 110),
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}

class _LazyIndexedStack extends StatefulWidget {
  final int index;
  final List<Widget> children;

  const _LazyIndexedStack({
    required this.index,
    required this.children,
  });

  @override
  State<_LazyIndexedStack> createState() => _LazyIndexedStackState();
}

class _LazyIndexedStackState extends State<_LazyIndexedStack> {
  final Set<int> _opened = {};

  @override
  void initState() {
    super.initState();
    _opened.add(widget.index);
  }

  @override
  void didUpdateWidget(covariant _LazyIndexedStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    _opened.add(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: widget.index,
      children: [
        for (var i = 0; i < widget.children.length; i++)
          TickerMode(
            enabled: i == widget.index,
            child: RepaintBoundary(
              child: _opened.contains(i)
                  ? widget.children[i]
                  : const SizedBox.shrink(),
            ),
          ),
      ],
    );
  }
}

const int kMaxFreeGoalsLimit = 100;

Future<bool> isGoalLimitReached() async {
  if (await SecureStorageService.isSubscribed()) {
    return false;
  }

  final goals = await SecureGoalsStorageService.getGoals();
  final moneyGoals = await SecureMoneyGoalsStorageService.getGoals();
  final int totalGoalsCount = goals.length + moneyGoals.length;

  return totalGoalsCount >= kMaxFreeGoalsLimit;
}

Future<bool> isTaskLimitReachedForWeek(DateTime weekStart) async {
  if (await SecureStorageService.isSubscribed()) {
    return false;
  }

  final weekEnd = weekStart.add(const Duration(days: 6));
  final allTasks = await SecurePlannerStorageService.getTasks();

  final tasksInWeek = allTasks.where((task) {
    final taskDate = DateTime(task.date.year, task.date.month, task.date.day);
    final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
    final end = DateTime(weekEnd.year, weekEnd.month, weekEnd.day);

    return (taskDate.isAtSameMomentAs(start) || taskDate.isAfter(start)) &&
        (taskDate.isAtSameMomentAs(end) || taskDate.isBefore(end));
  }).length;

  const int maxWeeklyLimit = 1000;
  return tasksInWeek >= maxWeeklyLimit;
}

// this code was written by WAVES