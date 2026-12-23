// import 'dart:async';
// import 'dart:typed_data';
// import 'dart:ui';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:wave/generated/l10n.dart';
// import 'package:wave/liquid_glass/liquid_glass.dart';
// import 'package:wave/pages/addgoals.dart';
// import 'package:wave/pages/homepage/profile/subscription.dart';
// import 'package:wave/pages/homepage/statistics/statistics.dart';
// import 'package:wave/services/waveAi.dart';
// import 'package:wave/storage/model/goal_model.dart';
// import 'package:wave/storage/model/money_goal_model.dart';
// // import 'package:wave/pages/addgoals/moneygoal.dart';
// import 'package:wave/pages/homepage/goals/moneygoal/moneygoalPage.dart';
// // import 'package:wave/pages/addgoals/regulargoal.dart';
// import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart';
// import 'package:wave/services/reminder_sync.dart';
// import 'package:wave/pages/authpage.dart';
// import 'package:wave/pages/homepage/planner/planner.dart';
// import 'package:wave/pages/homepage/profile/help.dart';
// import 'package:wave/pages/homepage/profile/devices.dart';
// import 'package:wave/services/device_service.dart';
// import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart'
//     as rgp
//     show TaskNotificationService;
// import 'package:wave/widgets/home_banner.dart';
// import 'package:wave/pages/homepage/profile/profile.dart';
// import 'package:wave/pages/homepage/profile/settingsapp.dart';
// import 'package:flutter_inset_shadow/flutter_inset_shadow.dart' as inset;
// import 'package:wave/services/data_sync_service.dart';
// import 'package:wave/storage/secure.dart';
// import 'package:wave/storage/secure_goals.dart';
// import 'package:wave/storage/secure_money_goals.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:wave/storage/secure_planner.dart';
// import 'package:wave/widgets/subscription_bottom_sheet.dart';
// import 'package:wave/widgets/water_island.dart';

// class Homepage extends StatefulWidget {
//   const Homepage({super.key});
//   @override
//   State<Homepage> createState() => _HomepageState();
// }

// enum TimePeriod { week, month, year }

// // Last subscription status from the server (false until it answers).
// bool waveServerSubscribed = false;

// class _HomepageState extends State<Homepage> with WidgetsBindingObserver {
//   Uint8List? profileImageBytes;
//   int currentPageIndex = 0;
//   String usrnm = "";
//   String ml = "";
//   bool _isSubscribed = false;
//   Key avatarKey = UniqueKey();
//   List<GoalModel> goals = [];
//   List<MoneyGoalModel> moneyGoals = [];
//   List<dynamic> allGoals = [];
//   final GlobalKey<PlannerPageState> _plannerKey = GlobalKey<PlannerPageState>();
//   final GlobalKey<HomeBannerState> _bannerKey = GlobalKey<HomeBannerState>();
//   DateTime? _subExpiry;
//   Timer? _deviceTimer;
//   bool _loggingOut = false;
//   bool _isGoalCreationOpen = false;
//   bool _animateNavSelection = true;
//   final ValueNotifier<double> _goalExpandProgress = ValueNotifier<double>(0);
//   final GlobalKey _overlayStackKey = GlobalKey();
//   final GlobalKey _addButtonKey = GlobalKey();
//   final GlobalKey _bottomNavKey = GlobalKey();
//   Rect? _goalStartTopRect;
//   Rect? _goalStartBottomRect;
//   final ScrollController _goalsScrollController = ScrollController();
//   final GlobalKey _newGoalCardKey = GlobalKey();
//   String? _animatingGoalId;
//   final GlobalKey _newMoneyGoalCardKey = GlobalKey();
//   String? _animatingMoneyGoalId;
//   double _slotT = 1;

//   String formatAmount(double amount) {
//     return amount == amount.truncateToDouble()
//         ? amount.toInt().toString()
//         : amount.toString();
//   }

//   TimePeriod selectedPeriod = TimePeriod.week;
//   String _getPeriodLabel(TimePeriod period) {
//     switch (period) {
//       case TimePeriod.week:
//         return S.of(context).znd;
//       case TimePeriod.month:
//         return S.of(context).zmc;
//       case TimePeriod.year:
//         return S.of(context).zgd;
//     }
//   }

//   Widget _buildGlassButton({
//     required BuildContext context,
//     required VoidCallback onPressed,
//     required Widget child,
//   }) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     return GestureDetector(
//       onTap: onPressed,
//       child: Container(
//         width: 48,
//         height: 48,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: isDark
//                 ? [
//                     Colors.white.withOpacity(0.15),
//                     Colors.white.withOpacity(0.04),
//                   ]
//                 : [
//                     Colors.white.withOpacity(0.75),
//                     Colors.white.withOpacity(0.35),
//                   ],
//           ),
//           border: Border.all(
//             color: Colors.white.withOpacity(isDark ? 0.22 : 0.55),
//             width: 1.0,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(isDark ? 0.35 : 0.08),
//               blurRadius: 6,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         alignment: Alignment.center,
//         child: child,
//       ),
//     );
//   }

//   bool _isDateExpired(String dateStr) {
//     try {
//       final parts = dateStr.split('.');
//       if (parts.length != 3) return false;
//       final date = DateTime(
//         int.parse(parts[2]),
//         int.parse(parts[1]),
//         int.parse(parts[0]),
//       );
//       return date.isBefore(
//         DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
//       );
//     } catch (_) {
//       return false;
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     loadUser();
//     _runBackgroundSync();
//     _checkDevice(force: true);
//     _deviceTimer = Timer.periodic(
//       const Duration(minutes: 2),
//       (_) => _checkDevice(),
//     );
//   }

//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     _deviceTimer?.cancel();
//     _goalExpandProgress.dispose();
//     _goalsScrollController.dispose();
//     super.dispose();
//   }

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     if (state == AppLifecycleState.resumed) _checkDevice();
//   }

//   Future<void> _checkDevice({bool force = false}) async {
//     if (Supabase.instance.client.auth.currentUser == null) return;
//     final result = await DeviceService.sync(force: force);
//     if (result == DeviceSyncResult.removed) {
//       await _remoteLogout();
//     } else if (result == DeviceSyncResult.ok) {
//       _bannerKey.currentState?.reload();
//     }
//   }

//   Future<void> _remoteLogout() async {
//     if (_loggingOut) return;
//     _loggingOut = true;
//     try {
//       await rgp.TaskNotificationService.cancelAllReminders();
//     } catch (_) {}
//     await DeviceService.clearLocal();
//     try {
//       await Supabase.instance.client.auth.signOut(scope: SignOutScope.local);
//     } catch (_) {}
//     await SecureStorageService.clear();
//     await SecureStorageService.deleteLocalAvatar();
//     CryptoEngine.forgetLocalKey();
//     _deviceTimer?.cancel();
//     if (!mounted) return;
//     Navigator.of(context).pushAndRemoveUntil(
//       MaterialPageRoute(builder: (context) => const AuthPage()),
//       (route) => false,
//     );
//   }

//   void _openSubscription() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => const Subscription()),
//     ).then((_) {
//       if (mounted) loadUser();
//     });
//   }

//   Rect? _getRectInOverlay(GlobalKey key) {
//     final overlayContext = _overlayStackKey.currentContext;
//     final targetContext = key.currentContext;

//     if (overlayContext == null || targetContext == null) {
//       return null;
//     }

//     final overlayBox = overlayContext.findRenderObject() as RenderBox?;
//     final targetBox = targetContext.findRenderObject() as RenderBox?;

//     if (overlayBox == null || targetBox == null) {
//       return null;
//     }

//     final globalPosition = targetBox.localToGlobal(Offset.zero);
//     final localPosition = overlayBox.globalToLocal(globalPosition);

//     return localPosition & targetBox.size;
//   }

//   /// Прямоугольник самой карточки, без внешнего отступа списка.
//   Rect? _visualGoalRect(GlobalKey key) {
//     final raw = _getRectInOverlay(key);
//     if (raw == null) return null;

//     const horizontal = 20.0;
//     const vertical = 8.0;
//     final rect = Rect.fromLTWH(
//       raw.left + horizontal,
//       raw.top + vertical,
//       raw.width - horizontal * 2,
//       raw.height - vertical * 2,
//     );
//     if (rect.width < 10 || rect.height < 10) return null;
//     return rect;
//   }

//   EdgeInsets _goalsListPadding(BuildContext context) {
//     final safeBottom = MediaQuery.viewPaddingOf(context).bottom;
//     // Фиксированный отступ под навбар. Иначе при закрытии окна создания
//     // padding списка скачет вместе с высотой нижней панели.
//     return EdgeInsets.only(bottom: safeBottom + 84);
//   }

//   Widget _goalSlot({required bool reserve, required Widget child}) {
//     if (!reserve) return child;
//     return ClipRect(
//       child: Align(
//         alignment: Alignment.topCenter,
//         heightFactor: _slotT.clamp(0.0, 1.0),
//         child: child,
//       ),
//     );
//   }

//   Future<void> _growGoalSlot() async {
//     const frames = 10;
//     for (var i = 1; i <= frames; i++) {
//       if (!mounted) return;
//       setState(() {
//         _slotT = Curves.easeOutCubic.transform(i / frames);
//       });
//       await WidgetsBinding.instance.endOfFrame;
//     }
//   }

//   Future<void> _scrollNewCardIntoView(GlobalKey key) async {
//     if (!_goalsScrollController.hasClients) return;
//     final cardContext = key.currentContext;
//     if (cardContext == null) return;

//     final cardBox = cardContext.findRenderObject() as RenderBox?;
//     if (cardBox == null || !cardBox.hasSize) return;

//     final scrollable = Scrollable.maybeOf(cardContext);
//     final viewportBox = scrollable?.context.findRenderObject() as RenderBox?;
//     if (viewportBox == null || !viewportBox.hasSize) return;

//     final cardTop = cardBox.localToGlobal(Offset.zero).dy + 8;
//     final cardBottom = cardTop + (cardBox.size.height - 16);
//     final viewTop = viewportBox.localToGlobal(Offset.zero).dy;
//     final viewBottom = viewTop + viewportBox.size.height;

//     // Верхняя панель почти не заходит в список, нижние панели закрывают низ.
//     const topClearance = 12.0;
//     const bottomClearance = 156.0;
//     final safeTop = viewTop + topClearance;
//     final safeBottom = viewBottom - bottomClearance;

//     var delta = 0.0;
//     if (cardBottom > safeBottom) {
//       delta = cardBottom - safeBottom;
//     } else if (cardTop < safeTop) {
//       delta = cardTop - safeTop;
//     }
//     if (delta.abs() < 1) return;

//     final position = _goalsScrollController.position;
//     final target = (position.pixels + delta).clamp(
//       0.0,
//       position.maxScrollExtent,
//     );
//     if ((target - position.pixels).abs() < 1) return;

//     await _goalsScrollController.animateTo(
//       target,
//       duration: const Duration(milliseconds: 460),
//       curve: Curves.easeInOutCubic,
//     );
//   }

//   Future<Rect?> _placeNewCard(GlobalKey key) async {
//     if (!mounted) return null;

//     await _growGoalSlot();
//     if (!mounted || !_goalsScrollController.hasClients) return null;

//     await _scrollNewCardIntoView(key);
//     if (!mounted) return null;

//     await WidgetsBinding.instance.endOfFrame;
//     await WidgetsBinding.instance.endOfFrame;
//     return _visualGoalRect(key);
//   }

//   void _openGoalCreationWindow() {
//     final topRect = _getRectInOverlay(_addButtonKey);
//     final bottomRect = _getRectInOverlay(_bottomNavKey);

//     if (topRect == null || bottomRect == null) return;

//     _goalExpandProgress.value = 0;
//     setState(() {
//       _goalStartTopRect = topRect;
//       _goalStartBottomRect = bottomRect;
//       _isGoalCreationOpen = true;
//       _animateNavSelection = false;
//     });
//   }

//   Future<void> _closeGoalCreationWindow() async {
//     if (!mounted) return;

//     _goalExpandProgress.value = 0;
//     setState(() {
//       _isGoalCreationOpen = false;
//       _animateNavSelection = false;
//     });

//     // Даём панели доехать, потом снова двигаем пятно выбора.
//     await Future<void>.delayed(const Duration(milliseconds: 360));
//     if (!mounted) return;

//     setState(() {
//       _animateNavSelection = true;
//     });

//     await loadUser();
//   }

//   Future<Rect?> _onGoalReady(String goalName) async {
//     if (!mounted) return null;

//     final loadedGoals = await SecureGoalsStorageService.getGoals();
//     final loadedMoneyGoals = await SecureMoneyGoalsStorageService.getGoals();

//     GoalModel? goal;
//     for (final g in loadedGoals.reversed) {
//       if (g.name == goalName) {
//         goal = g;
//         break;
//       }
//     }
//     goal ??= loadedGoals.isNotEmpty ? loadedGoals.last : null;
//     if (goal == null) return null;

//     return _prepareNewGoalCard(goal, loadedGoals, loadedMoneyGoals);
//   }

//   Future<Rect?> _prepareNewGoalCard(
//     GoalModel goal, [
//     List<GoalModel>? loadedGoals,
//     List<MoneyGoalModel>? loadedMoneyGoals,
//   ]) async {
//     if (!mounted) return null;

//     setState(() {
//       _slotT = 0;
//       _animatingGoalId = goal.id;
//       goals = loadedGoals ?? goals;
//       moneyGoals = loadedMoneyGoals ?? moneyGoals;
//       if (!goals.any((g) => g.id == goal.id)) {
//         goals = [...goals, goal];
//       }
//       allGoals = [...goals, ...moneyGoals];
//       allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
//     });

//     return _placeNewCard(_newGoalCardKey);
//   }

//   Future<Rect?> _onMoneyGoalReady(MoneyGoalModel goal) async {
//     if (!mounted) return null;

//     final loadedGoals = await SecureGoalsStorageService.getGoals();
//     final loadedMoneyGoals = await SecureMoneyGoalsStorageService.getGoals();

//     MoneyGoalModel? savedGoal;
//     for (final g in loadedMoneyGoals.reversed) {
//       if (g.id == goal.id) {
//         savedGoal = g;
//         break;
//       }
//     }
//     savedGoal ??= loadedMoneyGoals.isNotEmpty ? loadedMoneyGoals.last : null;
//     if (savedGoal == null) return null;

//     return _prepareNewMoneyGoalCard(savedGoal, loadedGoals, loadedMoneyGoals);
//   }

//   Future<Rect?> _prepareNewMoneyGoalCard(
//     MoneyGoalModel goal, [
//     List<GoalModel>? loadedGoals,
//     List<MoneyGoalModel>? loadedMoneyGoals,
//   ]) async {
//     if (!mounted) return null;

//     setState(() {
//       _slotT = 0;
//       _animatingMoneyGoalId = goal.id;
//       goals = loadedGoals ?? goals;
//       moneyGoals = loadedMoneyGoals ?? moneyGoals;
//       if (!moneyGoals.any((g) => g.id == goal.id)) {
//         moneyGoals = [...moneyGoals, goal];
//       }
//       allGoals = [...goals, ...moneyGoals];
//       allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
//     });

//     return _placeNewCard(_newMoneyGoalCardKey);
//   }

//   void _finishGoalFlight() {
//     if (!mounted) return;

//     setState(() {
//       _animatingGoalId = null;
//       _animatingMoneyGoalId = null;
//       _slotT = 1;
//     });
//   }

//   Future<void> _togglePinGoal(GoalModel goal) async {
//     final updatedGoal = goal.copyWith(pinned: !goal.pinned);

//     setState(() {
//       int idx = allGoals.indexWhere((g) => g is GoalModel && g.id == goal.id);
//       if (idx != -1) {
//         allGoals[idx] = updatedGoal;
//         allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
//       }
//     });

//     await SecureGoalsStorageService.updateGoal(updatedGoal);
//     await DataSyncService.uploadSingleRegularGoal(updatedGoal);
//   }

//   Future<void> _togglePinMoneyGoal(MoneyGoalModel goal) async {
//     final updatedGoal = goal.copyWith(pinned: !goal.pinned);

//     setState(() {
//       int idx = allGoals.indexWhere(
//         (g) => g is MoneyGoalModel && g.id == goal.id,
//       );
//       if (idx != -1) {
//         allGoals[idx] = updatedGoal;
//         allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
//       }
//     });

//     await SecureMoneyGoalsStorageService.updateGoal(updatedGoal);
//     await DataSyncService.uploadSingleMoneyGoal(updatedGoal);
//   }

//   void _runBackgroundSync() {
//     DataSyncService.downloadAllDataFromServer()
//         .then((_) {
//           if (mounted) {
//             SecureGoalsStorageService.getGoals().then((loadedGoals) {
//               SecureMoneyGoalsStorageService.getGoals().then((
//                 loadedMoneyGoals,
//               ) {
//                 if (mounted) {
//                   setState(() {
//                     goals = loadedGoals;
//                     moneyGoals = loadedMoneyGoals;
//                     allGoals = [...loadedGoals, ...loadedMoneyGoals];
//                     allGoals.sort(
//                       (a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1),
//                     );
//                   });
//                 }
//               });
//             });
//             SecureStorageService.getAvatarBytes().then((bytes) {
//               if (mounted && bytes != null) {
//                 setState(() {
//                   profileImageBytes = bytes;
//                   avatarKey = UniqueKey();
//                 });
//               }
//             });
//           }
//         })
//         .catchError((e) {
//           print('Background synchronization error: $e');
//         });
//   }

//   Future<void> loadUser() async {
//     final name = await SecureStorageService.getName();
//     final mail = await SecureStorageService.getMail();
//     final avatarBytes = await SecureStorageService.getAvatarBytes();
//     final loadedGoals = await SecureGoalsStorageService.getGoals();
//     final loadedMoneyGoals = await SecureMoneyGoalsStorageService.getGoals();

//     bool serverSubscribed = false;
//     DateTime? subExpiry = _subExpiry;
//     final userId = Supabase.instance.client.auth.currentUser?.id;
//     if (userId != null) {
//       try {
//         final profileData = await Supabase.instance.client
//             .from('profiles')
//             .select('is_subscribed, subscription_expiry')
//             .eq('id', userId)
//             .maybeSingle();

//         serverSubscribed =
//             profileData != null && (profileData['is_subscribed'] ?? false);
//         final expiryStr = profileData?['subscription_expiry'] as String?;
//         subExpiry = expiryStr == null
//             ? null
//             : DateTime.tryParse(expiryStr)?.toLocal();
//         if (serverSubscribed && expiryStr != null) {
//           final expiry = DateTime.tryParse(expiryStr);
//           if (expiry != null && expiry.isBefore(DateTime.now())) {
//             serverSubscribed = false;
//             await Supabase.instance.client
//                 .from('profiles')
//                 .update({'is_subscribed': false})
//                 .eq('id', userId);
//           }
//         }

//         await SecureStorageService.setSubscribed(serverSubscribed);
//       } catch (e) {
//         print('[Homepage Sub Sync Error] $e');
//         serverSubscribed = await SecureStorageService.isSubscribed();
//       }
//     } else {
//       serverSubscribed = await SecureStorageService.isSubscribed();
//     }

//     if (!mounted) return;
//     if (avatarBytes != null) {
//       await MemoryImage(avatarBytes).evict();
//     }

//     setState(() {
//       usrnm = name ?? '';
//       ml = mail ?? '';
//       _isSubscribed = serverSubscribed;
//       _subExpiry = subExpiry;
//       waveServerSubscribed = serverSubscribed;
//       if (!serverSubscribed && currentPageIndex == 2) currentPageIndex = 0;
//       profileImageBytes = avatarBytes;
//       avatarKey = UniqueKey();
//       goals = loadedGoals;
//       moneyGoals = loadedMoneyGoals;
//       allGoals = [...loadedGoals, ...loadedMoneyGoals];
//       allGoals.sort((a, b) => a.pinned == b.pinned ? 0 : (a.pinned ? -1 : 1));
//     });
//     _bannerKey.currentState?.reload();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final session = Supabase.instance.client.auth.currentSession;
//     if (session == null) {
//       return const AuthPage();
//     }
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     return Stack(
//       key: _overlayStackKey,
//       fit: StackFit.expand,
//       children: [
//         Scaffold(
//           extendBody: true,
//           appBar: AppBar(
//             scrolledUnderElevation: 0,
//             automaticallyImplyLeading: false,
//             centerTitle: false,
//             toolbarHeight: 100,
//             title: Padding(
//               padding: const EdgeInsets.only(left: 20),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Flexible(
//                     child: AnimatedSwitcher(
//                       duration: const Duration(milliseconds: 280),
//                       switchInCurve: Curves.easeOutCubic,
//                       switchOutCurve: Curves.easeInCubic,
//                       child: Text(
//                         key: ValueKey(currentPageIndex),
//                         currentPageIndex == 0
//                             ? S.of(context).goals
//                             : currentPageIndex == 1
//                             ? S.of(context).planner
//                             : currentPageIndex == 2
//                             ? S.of(context).statistics
//                             : S.of(context).profile,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(
//                           fontFamily: 'Nunito',
//                           fontVariations: [
//                             FontVariation('wdth', 115),
//                             FontVariation('wght', 750),
//                           ],
//                           fontSize: 26,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                   if (currentPageIndex == 3 && _isSubscribed) ...[
//                     const SizedBox(width: 1),
//                     GestureDetector(
//                       onTap: () {
//                         SubscriptionIsland.show(
//                           context,
//                           onFinished: () {
//                             if (context.mounted) {
//                               loadUser();
//                             }
//                           },
//                         );
//                       },
//                       child: const Text(
//                         '+',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontFamily: 'Nunito',
//                           fontVariations: [
//                             FontVariation('wdth', 115),
//                             FontVariation('wght', 750),
//                           ],
//                           fontSize: 25,
//                           color: Color.fromARGB(255, 0, 110, 200),
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//             actions: currentPageIndex == 2
//                 ? [
//                     Padding(
//                       padding: const EdgeInsets.only(right: 20),
//                       child: DropdownButtonHideUnderline(
//                         child: DropdownButton<TimePeriod>(
//                           isDense: true,
//                           isExpanded: false,
//                           alignment: Alignment.centerRight,
//                           value: selectedPeriod,
//                           borderRadius: BorderRadius.circular(20),
//                           icon: const Padding(
//                             padding: EdgeInsets.only(left: 5),
//                             child: Icon(
//                               Icons.unfold_more_rounded,
//                               color: Color.fromARGB(255, 110, 110, 110),
//                               size: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Color.fromARGB(255, 110, 110, 110),
//                           ),
//                           onChanged: (TimePeriod? newValue) {
//                             if (newValue != null) {
//                               setState(() {
//                                 selectedPeriod = newValue;
//                               });
//                             }
//                           },
//                           items: TimePeriod.values.map((TimePeriod period) {
//                             return DropdownMenuItem<TimePeriod>(
//                               value: period,
//                               child: Text(_getPeriodLabel(period)),
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                     ),
//                   ]
//                 : (currentPageIndex == 0 || currentPageIndex == 1)
//                 ? [
//                     if (_isSubscribed)
//                       Padding(
//                         padding: const EdgeInsets.only(right: 10),
//                         child: Center(
//                           child: _buildGlassButton(
//                             context: context,
//                             onPressed: () async {
//                               if (!_isSubscribed) return;

//                               if (!context.mounted) return;
//                               // Navigator.push(
//                               //   context,
//                               //   MaterialPageRoute(
//                               //     builder: (context) => const WaveAi(),
//                               //   ),
//                               // );
//                             },
//                             child: const Text(
//                               "Ai",
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     Padding(
//                       padding: const EdgeInsets.only(right: 15),
//                       child: Center(
//                         child: Opacity(
//                           opacity: _isGoalCreationOpen ? 0 : 1,
//                           child: KeyedSubtree(
//                             key: _addButtonKey,
//                             child: _buildGlassButton(
//                               context: context,
//                               onPressed: () async {
//                                 if (currentPageIndex == 0) {
//                                   final bool goalLimitReached =
//                                       await isGoalLimitReached();

//                                   if (goalLimitReached) {
//                                     if (!context.mounted) return;
//                                     showSubscriptionBottomSheet(context);
//                                     return;
//                                   }

//                                   _openGoalCreationWindow();
//                                 } else if (currentPageIndex == 1) {
//                                   _plannerKey.currentState?.openAddTaskSheet();

//                                   try {
//                                     await DataSyncService.downloadAllDataFromServer();
//                                   } catch (e) {
//                                     print("Loading error: $e");
//                                   }

//                                   if (mounted) {
//                                     await loadUser();
//                                   }
//                                 }
//                               },
//                               child: const Icon(Icons.add, size: 26),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ]
//                 : null,
//           ),
//           // Только спейсер: сам навбар рисуем поверх Stack, чтобы не было
//           // белой подложки Scaffold и scrim его не перекрывал.
//           bottomNavigationBar: ValueListenableBuilder<double>(
//             valueListenable: _goalExpandProgress,
//             builder: (context, expand, _) {
//               final panelHeight = lerpDouble(
//                 68,
//                 kGoalCreationExpandedBottomHeight,
//                 expand,
//               )!;
//               final bottomInset = MediaQuery.of(context).padding.bottom;
//               return SizedBox(height: panelHeight + 16 + bottomInset);
//             },
//           ),
//           body: AnimatedSwitcher(
//             duration: const Duration(milliseconds: 320),
//             switchInCurve: Curves.easeOutCubic,
//             switchOutCurve: Curves.easeInCubic,
//             layoutBuilder: (current, previous) {
//               return Stack(
//                 fit: StackFit.expand,
//                 children: [...previous, if (current != null) current],
//               );
//             },
//             transitionBuilder: (child, animation) {
//               return FadeTransition(
//                 opacity: animation,
//                 child: SlideTransition(
//                   position: Tween<Offset>(
//                     begin: const Offset(0, 0.02),
//                     end: Offset.zero,
//                   ).animate(animation),
//                   child: child,
//                 ),
//               );
//             },
//             child: KeyedSubtree(
//               key: ValueKey(currentPageIndex),
//               child: [
//                 RefreshIndicator(
//                   onRefresh: loadUser,
//                   child: Column(
//                     children: [
//                       HomeBanner(
//                         key: _bannerKey,
//                         isSubscribed: _isSubscribed,
//                         subscriptionExpiry: _subExpiry,
//                         onOpenSubscription: _openSubscription,
//                       ),
//                       Expanded(
//                         child: allGoals.isEmpty
//                             ? ListView(
//                                 padding: _goalsListPadding(context),
//                                 children: [
//                                   SizedBox(
//                                     height:
//                                         MediaQuery.of(context).size.height *
//                                         0.7,
//                                     child: Center(
//                                       child: Column(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         children: [
//                                           Text(
//                                             S.of(context).hr,
//                                             style: const TextStyle(
//                                               fontSize: 20,
//                                               fontWeight: FontWeight.bold,
//                                               color: Color.fromARGB(
//                                                 255,
//                                                 110,
//                                                 110,
//                                                 110,
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               )
//                             : ListView.builder(
//                                 controller: _goalsScrollController,
//                                 padding: _goalsListPadding(context),
//                                 itemCount: allGoals.length,
//                                 itemBuilder: (context, index) {
//                                   final item = allGoals[index];
//                                   if (item is GoalModel) {
//                                     final goal = item;
//                                     final isDone = goal.progress >= 1.0;
//                                     return _goalSlot(
//                                       reserve: goal.id == _animatingGoalId,
//                                       child: Opacity(
//                                         opacity: goal.id == _animatingGoalId
//                                             ? 0
//                                             : 1,
//                                         child: Container(
//                                           key: goal.id == _animatingGoalId
//                                               ? _newGoalCardKey
//                                               : null,
//                                           margin: const EdgeInsets.symmetric(
//                                             horizontal: 20,
//                                             vertical: 8,
//                                           ),
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(
//                                               34,
//                                             ),
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color: Theme.of(
//                                                   context,
//                                                 ).shadowColor,
//                                                 blurRadius: 10,
//                                                 offset: const Offset(0, 5),
//                                               ),
//                                             ],
//                                           ),
//                                           child: ClipRRect(
//                                             borderRadius: BorderRadius.circular(
//                                               34,
//                                             ),
//                                             child: Dismissible(
//                                               key: Key('goal_${goal.id}'),
//                                               direction:
//                                                   DismissDirection.endToStart,
//                                               onDismissed: (_) async {
//                                                 try {
//                                                   final goalTasks =
//                                                       await SecureGoalsStorageService.getGoalTasks(
//                                                         goal.id,
//                                                       );
//                                                   await cancelTaskReminders(
//                                                     goalTasks.map((t) => t.id),
//                                                   );
//                                                 } catch (_) {}
//                                                 await SecureGoalsStorageService.deleteGoal(
//                                                   goal.id,
//                                                 );
//                                                 await loadUser();
//                                               },
//                                               background: Container(
//                                                 color: Colors.red,
//                                                 alignment:
//                                                     Alignment.centerRight,
//                                                 padding: const EdgeInsets.only(
//                                                   right: 28,
//                                                 ),
//                                                 child: const Icon(
//                                                   Icons.delete_outline,
//                                                   color: Colors.white,
//                                                   size: 28,
//                                                 ),
//                                               ),
//                                               child: GestureDetector(
//                                                 onLongPressStart: (details) async {
//                                                   final selected = await showMenu(
//                                                     context: context,
//                                                     shape: RoundedRectangleBorder(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                             34,
//                                                           ),
//                                                     ),
//                                                     position:
//                                                         RelativeRect.fromLTRB(
//                                                           details
//                                                               .globalPosition
//                                                               .dx,
//                                                           details
//                                                               .globalPosition
//                                                               .dy,
//                                                           details
//                                                               .globalPosition
//                                                               .dx,
//                                                           details
//                                                               .globalPosition
//                                                               .dy,
//                                                         ),
//                                                     items: [
//                                                       PopupMenuItem(
//                                                         value: 'pin',
//                                                         child: Text(
//                                                           goal.pinned
//                                                               ? S
//                                                                     .of(context)
//                                                                     .otkrp
//                                                               : S
//                                                                     .of(context)
//                                                                     .zakrp,
//                                                           style:
//                                                               const TextStyle(
//                                                                 fontSize: 16,
//                                                               ),
//                                                         ),
//                                                       ),
//                                                       PopupMenuItem(
//                                                         value: 'edit',
//                                                         child: Text(
//                                                           S.of(context).izmen,
//                                                           style:
//                                                               const TextStyle(
//                                                                 fontSize: 16,
//                                                               ),
//                                                         ),
//                                                       ),
//                                                       PopupMenuItem(
//                                                         value: 'share',
//                                                         child: Text(
//                                                           S.of(context).pod,
//                                                           style:
//                                                               const TextStyle(
//                                                                 fontSize: 16,
//                                                               ),
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   );

//                                                   if (selected == 'pin') {
//                                                     await _togglePinGoal(goal);
//                                                   }

//                                                   if (selected == 'edit') {
//                                                     await Navigator.push(
//                                                       context,
//                                                       MaterialPageRoute(
//                                                         builder: (_) =>
//                                                             RegularGoal(
//                                                               existingGoal:
//                                                                   goal,
//                                                             ),
//                                                       ),
//                                                     );
//                                                     await loadUser();
//                                                   }
//                                                   if (selected == 'share') {
//                                                     await Share.share(
//                                                       '${S.of(context).sg} ${goal.name}\n'
//                                                       '${S.of(context).sp} ${(goal.progress * 100).toStringAsFixed(0)}%\n'
//                                                       '${S.of(context).sd} ${goal.date}',
//                                                     );
//                                                   }
//                                                 },
//                                                 onTap: () async {
//                                                   await Navigator.push(
//                                                     context,
//                                                     MaterialPageRoute(
//                                                       builder: (context) =>
//                                                           RegularGoalPage(
//                                                             goal: goal,
//                                                           ),
//                                                     ),
//                                                   );
//                                                   loadUser();
//                                                 },
//                                                 child: Container(
//                                                   constraints:
//                                                       const BoxConstraints(
//                                                         minHeight: 100,
//                                                       ),
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                         left: 25,
//                                                         right: 10,
//                                                       ),
//                                                   decoration: BoxDecoration(
//                                                     color: Theme.of(
//                                                       context,
//                                                     ).cardColor,
//                                                   ),
//                                                   child: Row(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .center,
//                                                     children: [
//                                                       Expanded(
//                                                         child: Column(
//                                                           crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .start,
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .center,
//                                                           children: [
//                                                             Row(
//                                                               children: [
//                                                                 Text(
//                                                                   goal.emoji,
//                                                                   style:
//                                                                       const TextStyle(
//                                                                         fontSize:
//                                                                             17,
//                                                                       ),
//                                                                 ),
//                                                                 const SizedBox(
//                                                                   width: 5,
//                                                                 ),
//                                                                 Expanded(
//                                                                   child: Row(
//                                                                     mainAxisSize:
//                                                                         MainAxisSize
//                                                                             .min,
//                                                                     children: [
//                                                                       Flexible(
//                                                                         child: Text(
//                                                                           goal.name,
//                                                                           maxLines:
//                                                                               1,
//                                                                           overflow:
//                                                                               TextOverflow.ellipsis,
//                                                                           style: TextStyle(
//                                                                             fontSize:
//                                                                                 17,
//                                                                             decoration:
//                                                                                 isDone
//                                                                                 ? TextDecoration.lineThrough
//                                                                                 : TextDecoration.none,
//                                                                           ),
//                                                                         ),
//                                                                       ),
//                                                                       if (goal
//                                                                           .pinned)
//                                                                         const Padding(
//                                                                           padding: EdgeInsets.only(
//                                                                             left:
//                                                                                 3,
//                                                                           ),
//                                                                           child: Icon(
//                                                                             Icons.push_pin,
//                                                                             size:
//                                                                                 15,
//                                                                             color:
//                                                                                 Colors.grey,
//                                                                           ),
//                                                                         ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                             const SizedBox(
//                                                               height: 10,
//                                                             ),
//                                                             Padding(
//                                                               padding:
//                                                                   const EdgeInsets.only(
//                                                                     right: 20,
//                                                                   ),
//                                                               child: ClipRRect(
//                                                                 borderRadius:
//                                                                     BorderRadius.circular(
//                                                                       20,
//                                                                     ),
//                                                                 child: LinearProgressIndicator(
//                                                                   value: goal
//                                                                       .progress,
//                                                                   minHeight: 6,
//                                                                   backgroundColor:
//                                                                       Colors
//                                                                           .grey
//                                                                           .withOpacity(
//                                                                             0.2,
//                                                                           ),
//                                                                   valueColor:
//                                                                       const AlwaysStoppedAnimation<
//                                                                         Color
//                                                                       >(
//                                                                         Colors
//                                                                             .blue,
//                                                                       ),
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                             const SizedBox(
//                                                               height: 10,
//                                                             ),
//                                                             Row(
//                                                               children: [
//                                                                 Text(
//                                                                   '${(goal.progress * 100).toStringAsFixed(0)}%',
//                                                                   style: const TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     color:
//                                                                         Color.fromARGB(
//                                                                           255,
//                                                                           110,
//                                                                           110,
//                                                                           110,
//                                                                         ),
//                                                                   ),
//                                                                 ),
//                                                                 const SizedBox(
//                                                                   width: 5,
//                                                                 ),
//                                                                 const Text(
//                                                                   "•",
//                                                                   style: TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     color:
//                                                                         Color.fromARGB(
//                                                                           255,
//                                                                           110,
//                                                                           110,
//                                                                           110,
//                                                                         ),
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .bold,
//                                                                   ),
//                                                                 ),
//                                                                 const SizedBox(
//                                                                   width: 5,
//                                                                 ),
//                                                                 Text(
//                                                                   S
//                                                                       .of(
//                                                                         context,
//                                                                       )
//                                                                       .dd,
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                   style: TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     color:
//                                                                         _isDateExpired(
//                                                                           goal.date,
//                                                                         )
//                                                                         ? Colors
//                                                                               .red
//                                                                         : const Color.fromARGB(
//                                                                             255,
//                                                                             110,
//                                                                             110,
//                                                                             110,
//                                                                           ),
//                                                                   ),
//                                                                 ),
//                                                                 Text(
//                                                                   goal.date,
//                                                                   maxLines: 1,
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                   style: TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     color:
//                                                                         _isDateExpired(
//                                                                           goal.date,
//                                                                         )
//                                                                         ? Colors
//                                                                               .red
//                                                                         : const Color.fromARGB(
//                                                                             255,
//                                                                             110,
//                                                                             110,
//                                                                             110,
//                                                                           ),
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                       Container(
//                                                         width: 48,
//                                                         height: 48,
//                                                         decoration:
//                                                             inset.BoxDecoration(
//                                                               shape: BoxShape
//                                                                   .circle,
//                                                               color: Theme.of(
//                                                                 context,
//                                                               ).cardColor,
//                                                               boxShadow: [
//                                                                 inset.BoxShadow(
//                                                                   color: Theme.of(
//                                                                     context,
//                                                                   ).shadowColor,
//                                                                   blurRadius: 6,
//                                                                   offset:
//                                                                       const Offset(
//                                                                         0,
//                                                                         3,
//                                                                       ),
//                                                                   inset: true,
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                         child: const Center(
//                                                           child: Text(
//                                                             '>',
//                                                             style: TextStyle(
//                                                               fontSize: 24,
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     );
//                                   } else if (item is MoneyGoalModel) {
//                                     final moneyGoal = item;
//                                     final isDone = moneyGoal.progress >= 1.0;
//                                     return _goalSlot(
//                                       reserve:
//                                           moneyGoal.id == _animatingMoneyGoalId,
//                                       child: Opacity(
//                                         opacity:
//                                             moneyGoal.id ==
//                                                 _animatingMoneyGoalId
//                                             ? 0
//                                             : 1,
//                                         child: Container(
//                                           key:
//                                               moneyGoal.id ==
//                                                   _animatingMoneyGoalId
//                                               ? _newMoneyGoalCardKey
//                                               : null,
//                                           margin: const EdgeInsets.symmetric(
//                                             horizontal: 20,
//                                             vertical: 8,
//                                           ),
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(
//                                               34,
//                                             ),
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color: Theme.of(
//                                                   context,
//                                                 ).shadowColor,
//                                                 blurRadius: 10,
//                                                 offset: const Offset(0, 5),
//                                               ),
//                                             ],
//                                           ),
//                                           child: ClipRRect(
//                                             borderRadius: BorderRadius.circular(
//                                               34,
//                                             ),
//                                             child: Dismissible(
//                                               key: Key('money_${moneyGoal.id}'),
//                                               direction:
//                                                   DismissDirection.endToStart,
//                                               onDismissed: (_) async {
//                                                 await SecureMoneyGoalsStorageService.deleteGoal(
//                                                   moneyGoal.id,
//                                                 );
//                                                 await loadUser();
//                                               },
//                                               background: Container(
//                                                 color: Colors.red,
//                                                 alignment:
//                                                     Alignment.centerRight,
//                                                 padding: const EdgeInsets.only(
//                                                   right: 28,
//                                                 ),
//                                                 child: const Icon(
//                                                   Icons.delete_outline,
//                                                   color: Colors.white,
//                                                   size: 28,
//                                                 ),
//                                               ),
//                                               child: GestureDetector(
//                                                 onLongPressStart: (details) async {
//                                                   final selected = await showMenu(
//                                                     context: context,
//                                                     shape: RoundedRectangleBorder(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                             34,
//                                                           ),
//                                                     ),
//                                                     position:
//                                                         RelativeRect.fromLTRB(
//                                                           details
//                                                               .globalPosition
//                                                               .dx,
//                                                           details
//                                                               .globalPosition
//                                                               .dy,
//                                                           details
//                                                               .globalPosition
//                                                               .dx,
//                                                           details
//                                                               .globalPosition
//                                                               .dy,
//                                                         ),
//                                                     items: [
//                                                       PopupMenuItem(
//                                                         value: 'pin',
//                                                         child: Text(
//                                                           moneyGoal.pinned
//                                                               ? S
//                                                                     .of(context)
//                                                                     .otkrp
//                                                               : S
//                                                                     .of(context)
//                                                                     .zakrp,
//                                                           style:
//                                                               const TextStyle(
//                                                                 fontSize: 16,
//                                                               ),
//                                                         ),
//                                                       ),
//                                                       PopupMenuItem(
//                                                         value: 'edit',
//                                                         child: Text(
//                                                           S.of(context).izmen,
//                                                           style:
//                                                               const TextStyle(
//                                                                 fontSize: 16,
//                                                               ),
//                                                         ),
//                                                       ),
//                                                       PopupMenuItem(
//                                                         value: 'share',
//                                                         child: Text(
//                                                           S.of(context).pod,
//                                                           style:
//                                                               const TextStyle(
//                                                                 fontSize: 16,
//                                                               ),
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   );

//                                                   if (selected == 'pin') {
//                                                     await _togglePinMoneyGoal(
//                                                       moneyGoal,
//                                                     );
//                                                   }

//                                                   if (selected == 'edit') {
//                                                     await Navigator.push(
//                                                       context,
//                                                       MaterialPageRoute(
//                                                         builder: (_) =>
//                                                             MoneyGoal(
//                                                               existingGoal:
//                                                                   moneyGoal,
//                                                             ),
//                                                       ),
//                                                     );
//                                                     await loadUser();
//                                                   }
//                                                   if (selected == 'share') {
//                                                     await Share.share(
//                                                       '${S.of(context).smg} ${moneyGoal.currency}${formatAmount(moneyGoal.targetAmount)}\n'
//                                                       '${S.of(context).sumg} ${moneyGoal.currency}${formatAmount(moneyGoal.currentAmount)}\n'
//                                                       '${S.of(context).sp} ${(moneyGoal.progress * 100).toStringAsFixed(0)}%\n'
//                                                       '${S.of(context).sd} ${moneyGoal.targetDate}',
//                                                     );
//                                                   }
//                                                 },
//                                                 onTap: () async {
//                                                   await Navigator.push(
//                                                     context,
//                                                     MaterialPageRoute(
//                                                       builder: (context) =>
//                                                           MoneyGoalPage(
//                                                             goal: moneyGoal,
//                                                           ),
//                                                     ),
//                                                   );
//                                                   loadUser();
//                                                 },
//                                                 child: Container(
//                                                   constraints:
//                                                       const BoxConstraints(
//                                                         minHeight: 100,
//                                                       ),
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                         left: 25,
//                                                         right: 10,
//                                                       ),
//                                                   decoration: BoxDecoration(
//                                                     color: Theme.of(
//                                                       context,
//                                                     ).cardColor,
//                                                   ),
//                                                   child: Row(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .center,
//                                                     children: [
//                                                       Expanded(
//                                                         child: Column(
//                                                           crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .start,
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .center,
//                                                           children: [
//                                                             Row(
//                                                               children: [
//                                                                 const Text(
//                                                                   '💰',
//                                                                   style:
//                                                                       TextStyle(
//                                                                         fontSize:
//                                                                             17,
//                                                                       ),
//                                                                 ),
//                                                                 const SizedBox(
//                                                                   width: 5,
//                                                                 ),
//                                                                 Text(
//                                                                   S
//                                                                       .of(
//                                                                         context,
//                                                                       )
//                                                                       .nak,
//                                                                   style: TextStyle(
//                                                                     fontSize:
//                                                                         17,
//                                                                     decoration:
//                                                                         isDone
//                                                                         ? TextDecoration
//                                                                               .lineThrough
//                                                                         : TextDecoration
//                                                                               .none,
//                                                                   ),
//                                                                 ),
//                                                                 const SizedBox(
//                                                                   width: 5,
//                                                                 ),
//                                                                 Expanded(
//                                                                   child: Row(
//                                                                     children: [
//                                                                       Expanded(
//                                                                         child: Row(
//                                                                           mainAxisSize:
//                                                                               MainAxisSize.min,
//                                                                           children: [
//                                                                             Flexible(
//                                                                               child: Text(
//                                                                                 '${moneyGoal.currency}${formatAmount(moneyGoal.targetAmount)}',
//                                                                                 maxLines: 1,
//                                                                                 overflow: TextOverflow.ellipsis,
//                                                                                 style: TextStyle(
//                                                                                   fontSize: 17,
//                                                                                   decoration: isDone
//                                                                                       ? TextDecoration.lineThrough
//                                                                                       : TextDecoration.none,
//                                                                                 ),
//                                                                               ),
//                                                                             ),
//                                                                             if (moneyGoal.pinned)
//                                                                               const Padding(
//                                                                                 padding: EdgeInsets.only(
//                                                                                   left: 3,
//                                                                                 ),
//                                                                                 child: Icon(
//                                                                                   Icons.push_pin,
//                                                                                   size: 15,
//                                                                                   color: Colors.grey,
//                                                                                 ),
//                                                                               ),
//                                                                           ],
//                                                                         ),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                             const SizedBox(
//                                                               height: 10,
//                                                             ),
//                                                             Padding(
//                                                               padding:
//                                                                   const EdgeInsets.only(
//                                                                     right: 20,
//                                                                   ),
//                                                               child: ClipRRect(
//                                                                 borderRadius:
//                                                                     BorderRadius.circular(
//                                                                       20,
//                                                                     ),
//                                                                 child: LinearProgressIndicator(
//                                                                   value: moneyGoal
//                                                                       .progress,
//                                                                   minHeight: 6,
//                                                                   backgroundColor:
//                                                                       Colors
//                                                                           .grey
//                                                                           .withOpacity(
//                                                                             0.2,
//                                                                           ),
//                                                                   valueColor:
//                                                                       const AlwaysStoppedAnimation<
//                                                                         Color
//                                                                       >(
//                                                                         Colors
//                                                                             .blue,
//                                                                       ),
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                             const SizedBox(
//                                                               height: 10,
//                                                             ),
//                                                             Row(
//                                                               children: [
//                                                                 Text(
//                                                                   '${(moneyGoal.progress * 100).toStringAsFixed(0)}%',
//                                                                   style: const TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     color:
//                                                                         Color.fromARGB(
//                                                                           255,
//                                                                           110,
//                                                                           110,
//                                                                           110,
//                                                                         ),
//                                                                   ),
//                                                                 ),
//                                                                 const SizedBox(
//                                                                   width: 5,
//                                                                 ),
//                                                                 const Text(
//                                                                   "•",
//                                                                   style: TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     color:
//                                                                         Color.fromARGB(
//                                                                           255,
//                                                                           110,
//                                                                           110,
//                                                                           110,
//                                                                         ),
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .bold,
//                                                                   ),
//                                                                 ),
//                                                                 const SizedBox(
//                                                                   width: 5,
//                                                                 ),
//                                                                 Text(
//                                                                   S
//                                                                       .of(
//                                                                         context,
//                                                                       )
//                                                                       .dd,
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                   style: TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     color:
//                                                                         _isDateExpired(
//                                                                           moneyGoal
//                                                                               .targetDate,
//                                                                         )
//                                                                         ? Colors
//                                                                               .red
//                                                                         : const Color.fromARGB(
//                                                                             255,
//                                                                             110,
//                                                                             110,
//                                                                             110,
//                                                                           ),
//                                                                   ),
//                                                                 ),
//                                                                 Text(
//                                                                   moneyGoal
//                                                                       .targetDate,
//                                                                   maxLines: 1,
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                   style: TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     color:
//                                                                         _isDateExpired(
//                                                                           moneyGoal
//                                                                               .targetDate,
//                                                                         )
//                                                                         ? Colors
//                                                                               .red
//                                                                         : const Color.fromARGB(
//                                                                             255,
//                                                                             110,
//                                                                             110,
//                                                                             110,
//                                                                           ),
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                       Container(
//                                                         width: 48,
//                                                         height: 48,
//                                                         decoration:
//                                                             inset.BoxDecoration(
//                                                               shape: BoxShape
//                                                                   .circle,
//                                                               color: Theme.of(
//                                                                 context,
//                                                               ).cardColor,
//                                                               boxShadow: [
//                                                                 inset.BoxShadow(
//                                                                   color: Theme.of(
//                                                                     context,
//                                                                   ).shadowColor,
//                                                                   blurRadius: 6,
//                                                                   offset:
//                                                                       const Offset(
//                                                                         0,
//                                                                         3,
//                                                                       ),
//                                                                   inset: true,
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                         child: const Center(
//                                                           child: Text(
//                                                             '>',
//                                                             style: TextStyle(
//                                                               fontSize: 24,
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     );
//                                   }
//                                   return const SizedBox.shrink();
//                                 },
//                               ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 PlannerPage(key: _plannerKey),

//                 // StatisticsPage(selectedPeriod: selectedPeriod),

//                 Stack(
//                   children: [
//                     RefreshIndicator(
//                       onRefresh: loadUser,
//                       child: ListView(
//                         children: [
//                           // profile
//                           GestureDetector(
//                             onTap: () async {
//                               await Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => const ProfilePage(),
//                                 ),
//                               );
//                               if (context.mounted) {
//                                 loadUser();
//                               }
//                             },
//                             child: Container(
//                               constraints: const BoxConstraints(minHeight: 100),
//                               margin: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 8,
//                               ),
//                               padding: const EdgeInsets.only(
//                                 left: 15,
//                                 right: 10,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: Theme.of(context).cardColor,
//                                 borderRadius: BorderRadius.circular(34),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Theme.of(context).shadowColor,
//                                     blurRadius: 10,
//                                     offset: const Offset(0, 5),
//                                   ),
//                                 ],
//                               ),
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Container(
//                                     key: avatarKey,
//                                     width: 70,
//                                     height: 70,
//                                     decoration: inset.BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       color: Theme.of(context).cardColor,
//                                       image: profileImageBytes != null
//                                           ? DecorationImage(
//                                               image: MemoryImage(
//                                                 profileImageBytes!,
//                                               ),
//                                               fit: BoxFit.cover,
//                                             )
//                                           : null,
//                                       boxShadow: [
//                                         inset.BoxShadow(
//                                           color: Theme.of(context).shadowColor,
//                                           blurRadius: 6,
//                                           offset: const Offset(0, 3),
//                                           inset: true,
//                                         ),
//                                       ],
//                                     ),
//                                     child: profileImageBytes == null
//                                         ? const Icon(
//                                             Icons.person,
//                                             size: 30,
//                                             color: Color.fromARGB(
//                                               255,
//                                               110,
//                                               110,
//                                               110,
//                                             ),
//                                           )
//                                         : null,
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         Text(
//                                           usrnm.isEmpty
//                                               ? S.of(context).nnm
//                                               : usrnm,
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: const TextStyle(
//                                             fontSize: 17,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                         Text(
//                                           ml.isEmpty ? S.of(context).nml : ml,
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: const TextStyle(
//                                             fontSize: 17,
//                                             color: Color.fromARGB(
//                                               255,
//                                               110,
//                                               110,
//                                               110,
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   Container(
//                                     width: 48,
//                                     height: 48,
//                                     decoration: inset.BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       color: Theme.of(context).cardColor,
//                                       boxShadow: [
//                                         inset.BoxShadow(
//                                           color: Theme.of(context).shadowColor,
//                                           blurRadius: 6,
//                                           offset: const Offset(0, 3),
//                                           inset: true,
//                                         ),
//                                       ],
//                                     ),
//                                     child: const Center(
//                                       child: Text(
//                                         '>',
//                                         style: TextStyle(fontSize: 24),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),

//                           // settings
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => const SettingsApp(),
//                                 ),
//                               );
//                             },
//                             child: Container(
//                               constraints: const BoxConstraints(minHeight: 50),
//                               margin: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 10,
//                               ),
//                               padding: const EdgeInsets.only(
//                                 left: 15,
//                                 right: 5,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: Theme.of(context).cardColor,
//                                 borderRadius: BorderRadius.circular(34),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Theme.of(context).shadowColor,
//                                     blurRadius: 10,
//                                     offset: const Offset(0, 5),
//                                   ),
//                                 ],
//                               ),
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Image.asset(
//                                     isDark
//                                         ? 'assets/icons/sectionicons/black/appsettingsblack.png'
//                                         : 'assets/icons/sectionicons/white/appsettingswhite.png',
//                                     width: 30,
//                                     height: 30,
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Expanded(
//                                     child: Text(
//                                       S.of(context).sttapp,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: const TextStyle(fontSize: 18),
//                                     ),
//                                   ),
//                                   const Icon(Icons.chevron_right),
//                                 ],
//                               ),
//                             ),
//                           ),

//                           // subscription
//                           if (_isSubscribed)
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) => const Subscription(),
//                                   ),
//                                 ).then((_) {
//                                   loadUser();
//                                 });
//                               },
//                               child: Container(
//                                 constraints: const BoxConstraints(
//                                   minHeight: 50,
//                                 ),
//                                 margin: const EdgeInsets.symmetric(
//                                   horizontal: 20,
//                                   vertical: 10,
//                                 ),
//                                 padding: const EdgeInsets.only(
//                                   left: 15,
//                                   right: 5,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Theme.of(context).cardColor,
//                                   borderRadius: BorderRadius.circular(34),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Theme.of(context).shadowColor,
//                                       blurRadius: 10,
//                                       offset: const Offset(0, 5),
//                                     ),
//                                   ],
//                                 ),
//                                 child: Row(
//                                   crossAxisAlignment: CrossAxisAlignment.center,
//                                   children: [
//                                     Image.asset(
//                                       isDark
//                                           ? 'assets/icons/sectionicons/black/subscribtionblack.png'
//                                           : 'assets/icons/sectionicons/white/subscribtionwhite.png',
//                                       width: 30,
//                                       height: 30,
//                                     ),
//                                     const SizedBox(width: 12),
//                                     Expanded(
//                                       child: Text(
//                                         S.of(context).sub,
//                                         overflow: TextOverflow.ellipsis,
//                                         style: const TextStyle(fontSize: 18),
//                                       ),
//                                     ),
//                                     const Icon(Icons.chevron_right),
//                                   ],
//                                 ),
//                               ),
//                             ),

//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => const DevicesPage(),
//                                 ),
//                               ).then((_) {
//                                 _bannerKey.currentState?.reload();
//                               });
//                             },
//                             child: Container(
//                               constraints: const BoxConstraints(minHeight: 50),
//                               margin: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 10,
//                               ),
//                               padding: const EdgeInsets.only(
//                                 left: 15,
//                                 right: 5,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: Theme.of(context).cardColor,
//                                 borderRadius: BorderRadius.circular(34),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Theme.of(context).shadowColor,
//                                     blurRadius: 10,
//                                     offset: const Offset(0, 5),
//                                   ),
//                                 ],
//                               ),
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   const SizedBox(
//                                     width: 30,
//                                     height: 30,
//                                     child: Icon(
//                                       Icons.devices_rounded,
//                                       size: 26,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Expanded(
//                                     child: Text(
//                                       S.of(context).devTitle,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: const TextStyle(fontSize: 18),
//                                     ),
//                                   ),
//                                   const Icon(Icons.chevron_right),
//                                 ],
//                               ),
//                             ),
//                           ),

//                           // help
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => const HelpForm(),
//                                 ),
//                               );
//                             },
//                             child: Container(
//                               constraints: const BoxConstraints(minHeight: 50),
//                               margin: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 10,
//                               ),
//                               padding: const EdgeInsets.only(
//                                 left: 15,
//                                 right: 5,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: Theme.of(context).cardColor,
//                                 borderRadius: BorderRadius.circular(34),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Theme.of(context).shadowColor,
//                                     blurRadius: 10,
//                                     offset: const Offset(0, 5),
//                                   ),
//                                 ],
//                               ),
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Image.asset(
//                                     isDark
//                                         ? 'assets/icons/sectionicons/black/helpblack.png'
//                                         : 'assets/icons/sectionicons/white/helpwhite.png',
//                                     width: 30,
//                                     height: 30,
//                                   ),
//                                   const SizedBox(width: 12),
//                                   Expanded(
//                                     child: Text(
//                                       S.of(context).hlp,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: const TextStyle(fontSize: 18),
//                                     ),
//                                   ),
//                                   const Icon(Icons.chevron_right),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 100),
//                         ],
//                       ),
//                     ),
//                     Positioned(
//                       right: 20,
//                       bottom: 120,
//                       child: ValueListenableBuilder<bool>(
//                         valueListenable: DataSyncService.isSyncing,
//                         builder: (context, isSyncing, child) {
//                           return ClipRRect(
//                             borderRadius: BorderRadius.circular(34),
//                             child: BackdropFilter(
//                               filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
//                               child: InkWell(
//                                 onTap: () => _showEncryptionInfo(context),
//                                 borderRadius: BorderRadius.circular(34),
//                                 child: Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 18,
//                                     vertical: 12,
//                                   ),
//                                   decoration: inset.BoxDecoration(
//                                     color: isDark
//                                         ? const Color.fromARGB(
//                                             255,
//                                             230,
//                                             230,
//                                             230,
//                                           ).withOpacity(0.2)
//                                         : const Color.fromARGB(
//                                             255,
//                                             230,
//                                             230,
//                                             230,
//                                           ).withOpacity(0.5),
//                                     borderRadius: BorderRadius.circular(34),
//                                     boxShadow: [
//                                       inset.BoxShadow(
//                                         color: Theme.of(context).shadowColor,
//                                         blurRadius: 6,
//                                         offset: const Offset(0, 3),
//                                         inset: true,
//                                       ),
//                                     ],
//                                   ),
//                                   child: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       const Icon(
//                                         Icons.lock_rounded,
//                                         color: Color.fromARGB(
//                                           255,
//                                           110,
//                                           110,
//                                           110,
//                                         ),
//                                         size: 20,
//                                       ),
//                                       const SizedBox(width: 10),
//                                       isSyncing
//                                           ? const SizedBox(
//                                               width: 16,
//                                               height: 16,
//                                               child: CircularProgressIndicator(
//                                                 strokeWidth: 2,
//                                                 valueColor:
//                                                     AlwaysStoppedAnimation<
//                                                       Color
//                                                     >(
//                                                       Color.fromARGB(
//                                                         255,
//                                                         110,
//                                                         110,
//                                                         110,
//                                                       ),
//                                                     ),
//                                               ),
//                                             )
//                                           : const Icon(
//                                               Icons.cloud_done_rounded,
//                                               color: Color.fromARGB(
//                                                 255,
//                                                 110,
//                                                 110,
//                                                 110,
//                                               ),
//                                               size: 20,
//                                             ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ][currentPageIndex],
//             ),
//           ),
//         ),

//         Positioned(
//           left: 0,
//           right: 0,
//           bottom: 0,
//           child: ValueListenableBuilder<double>(
//             valueListenable: _goalExpandProgress,
//             builder: (context, expand, _) {
//               // Линейно с оверлеем: к концу закрытия панель уже на месте,
//               // а не вспыхивает после удаления оверлея.
//               final navOpacity = (1.0 - expand).clamp(0.0, 1.0);
//               final settled =
//                   !_isGoalCreationOpen && expand < 0.01 && navOpacity > 0.99;
//               return Opacity(
//                 opacity: navOpacity,
//                 child: IgnorePointer(
//                   ignoring: navOpacity < 0.08,
//                   child: LiquidGlassNavBar(
//                     panelKey: _bottomNavKey,
//                     expandProgress: expand,
//                     contentOpacity: navOpacity,
//                     animateSelection: _animateNavSelection && settled,
//                     selectedIndex: (_isSubscribed ? [0, 1, 2, 3] : [0, 1, 3])
//                         .indexOf(currentPageIndex)
//                         .clamp(0, 3),
//                     onDestinationSelected: (navIndex) async {
//                       final index = (_isSubscribed
//                           ? [0, 1, 2, 3]
//                           : [0, 1, 3])[navIndex];
//                       if (index == 2 && !_isSubscribed) return;

//                       setState(() => currentPageIndex = index);
//                       loadUser();
//                       _runBackgroundSync();
//                     },
//                     items: [
//                       LiquidGlassItem(
//                         offIcon: 'assets/icons/pageicons/off/goalspage.png',
//                         onIcon: 'assets/icons/pageicons/on/goalspage.png',
//                         label: S.of(context).pn1,
//                       ),
//                       LiquidGlassItem(
//                         offIcon: 'assets/icons/pageicons/off/plannerpage.png',
//                         onIcon: 'assets/icons/pageicons/on/plannerpage.png',
//                         label: S.of(context).planner,
//                       ),
//                       if (_isSubscribed)
//                         LiquidGlassItem(
//                           offIcon:
//                               'assets/icons/pageicons/off/statisticspage.png',
//                           onIcon:
//                               'assets/icons/pageicons/on/statisticspage.png',
//                           label: S.of(context).statistics,
//                         ),
//                       LiquidGlassItem(
//                         offIcon: 'assets/icons/pageicons/off/profilepage.png',
//                         onIcon: 'assets/icons/pageicons/on/profilepage.png',
//                         label: S.of(context).profile,
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),

//         if (_isGoalCreationOpen &&
//             _goalStartTopRect != null &&
//             _goalStartBottomRect != null)
//           GoalCreationOverlay(
//             startTopRect: _goalStartTopRect!,
//             startBottomRect: _goalStartBottomRect!,
//             onClose: _closeGoalCreationWindow,
//             expandProgress: _goalExpandProgress,
//             onGoalReady: _onGoalReady,
//             onGoalSaved: _prepareNewGoalCard,
//             onMoneyGoalReady: _onMoneyGoalReady,
//             onFlightFinished: _finishGoalFlight,
//           ),
//       ],
//     );
//   }

//   void _showEncryptionInfo(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
//       ),
//       backgroundColor: Theme.of(context).cardColor,
//       builder: (context) {
//         return Padding(
//           padding: const EdgeInsets.all(24.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   const Icon(
//                     Icons.lock_rounded,
//                     color: Colors.greenAccent,
//                     size: 26,
//                   ),
//                   const SizedBox(width: 12),
//                   Text(
//                     S.of(context).danzah,
//                     style: TextStyle(
//                       color: Theme.of(context).textTheme.bodyLarge?.color,
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 S.of(context).opiszah,
//                 style: const TextStyle(
//                   color: Color.fromARGB(255, 110, 110, 110),
//                   fontSize: 16,
//                   height: 1.4,
//                 ),
//               ),
//               const SizedBox(height: 20),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// const int kMaxFreeGoalsLimit = 100;

// Future<bool> isGoalLimitReached() async {
//   if (await SecureStorageService.isSubscribed()) {
//     return false;
//   }

//   final goals = await SecureGoalsStorageService.getGoals();
//   final moneyGoals = await SecureMoneyGoalsStorageService.getGoals();
//   final int totalGoalsCount = goals.length + moneyGoals.length;

//   return totalGoalsCount >= kMaxFreeGoalsLimit;
// }

// Future<bool> isTaskLimitReachedForWeek(DateTime weekStart) async {
//   if (await SecureStorageService.isSubscribed()) {
//     return false;
//   }

//   final weekEnd = weekStart.add(const Duration(days: 6));
//   final allTasks = await SecurePlannerStorageService.getTasks();

//   final tasksInWeek = allTasks.where((task) {
//     final taskDate = DateTime(task.date.year, task.date.month, task.date.day);
//     final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
//     final end = DateTime(weekEnd.year, weekEnd.month, weekEnd.day);

//     return (taskDate.isAtSameMomentAs(start) || taskDate.isAfter(start)) &&
//         (taskDate.isAtSameMomentAs(end) || taskDate.isBefore(end));
//   }).length;

//   const int maxWeeklyLimit = 1000;
//   return tasksInWeek >= maxWeeklyLimit;
// }

// void showSubscriptionBottomSheet(BuildContext context) {
//   if (!waveServerSubscribed) return;
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(28.0)),
//     ),
//     builder: (context) => const SubscriptionBottomSheet(),
//   );
// }

// // this code was written by maksy
